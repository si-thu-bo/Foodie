import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foodie/models/message_model.dart';
import 'package:foodie/utils/consts.dart';
import 'package:foodie/utils/Kpo.dart';
import 'package:foodie/utils/Vary.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController(
    initialScrollOffset: 0,
  );

  List<Message> chats = [];
  final ImagePicker _picker = ImagePicker();
  File? file;

  _emitMessage(msg, type) {
    var sendMsg = {};
    sendMsg["from"] = Vary.user!.id;
    sendMsg["to"] = SHOP_ID;
    sendMsg["type"] = type;
    sendMsg["msg"] = msg;
    Kpo.socket?.emit("message", sendMsg);
  }

  _invokeSokcet() {
    Kpo.socket?.emit("loadMore", "");
    Kpo.socket?.on("message", (data) {
      Message msg = Message.fromJson(data);
      chats.add(msg);
      setState(() {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 200,
          duration: Duration(seconds: 1),
          curve: Curves.fastOutSlowIn,
        );
      });
    });
    Kpo.socket?.on("messages", (data) {
      List lisy = data as List;
      chats = lisy.map((e) => Message.fromJson(e)).toList();
      setState(() {});
    });
  }

  _uploadImage() async {
    var galleryUri = Uri.parse("$BASE_URL/imgUpload");
    http.MultipartRequest request = http.MultipartRequest("POST", galleryUri);
    http.MultipartFile multiPartFile = await http.MultipartFile.fromPath(
      "file",
      file?.path ?? "",
    );
    request.files.add(multiPartFile);
    request.headers["Authorization"] = "Bearer ${Vary.token}";

    await request.send().then((response) {
      if (response.statusCode == 200) {
        response.stream.transform(utf8.decoder).listen((value) {
          var data = jsonDecode(value);
          _emitMessage(data["result"], "image");
        });
      } else {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Image upload failed")));
        }
      }
    });
  }

  Future _getImage() async {
    final result = await _picker.pickImage(source: ImageSource.gallery);
    if (result != null) {
      file = File(result.path);
      _uploadImage();
    } else {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("No image selected")));
      }
    }
  }

  @override
  void initState() {
    _invokeSokcet();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var width = (MediaQuery.of(context).size.width / 3) * 2;
    return Scaffold(
      appBar: AppBar(
        title: Text("Chat with Customer Service"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: chats.length,
              itemBuilder: (context, index) {
                Message message = chats[index];
                if (message.from.id == SHOP_ID) {
                  if (message.type == "text") {
                    return _makeLeftText(width, message);
                  } else {
                    return _makeLeftImage(width, message);
                  }
                } else {
                  if (message.type == "text") {
                    return _makeRightText(width, message);
                  } else {
                    return _makeRightImage(width, message);
                  }
                }
              },
            ),
          ),
          Container(
            color: NOMAL_COLOR,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      _getImage();
                    },
                    child: Icon(
                      Icons.file_copy,
                      size: 30,
                      color: PRIMARY_COLOR,
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: _msgController,
                      style: TextStyle(color: PRIMARY_COLOR),
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: PRIMARY_COLOR,
                            width: 0.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: PRIMARY_COLOR,
                            width: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (_msgController.text.isNotEmpty) {
                        _emitMessage(_msgController.text, "text");
                        _msgController.clear();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Please enter a message")),
                        );
                      }
                    },
                    child: Icon(Icons.send, size: 30, color: PRIMARY_COLOR),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _makeLeftImage(width, Message msg) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: width,
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: SECONDARY_COLOR,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(40),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _makeTitleText(_getLeftName(msg)),
              Image.network(msg.msg, width: 200, height: 150),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [_makeDateText(Vary.getDate(msg.created))],
              ),
            ],
          ),
        ),
      ],
    );
  }

  _makeRightImage(width, Message msg) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: width,
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: SECONDARY_COLOR,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _makeTitleText(_getRightName(msg)),
              Image.network(msg.msg, width: 200, height: 150),
              _makeDateText(Vary.getDate(msg.created)),
            ],
          ),
        ),
      ],
    );
  }

  _makeRightText(width, Message msg) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: width,
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: SECONDARY_COLOR,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _makeTitleText(_getRightName(msg)),
              _makeMessageText(msg.msg),
              _makeDateText(Vary.getDate(msg.created)),
            ],
          ),
        ),
      ],
    );
  }

  _makeLeftText(width, Message msg) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: width,
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: SECONDARY_COLOR,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(40),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _makeTitleText(_getLeftName(msg)),
              _makeMessageText(msg.msg),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [_makeDateText(Vary.getDate(msg.created))],
              ),
            ],
          ),
        ),
      ],
    );
  }

  _makeTitleText(text) {
    return Text(
      text,
      style: TextStyle(
        color: NOMAL_COLOR,
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
        fontFamily: "Title",
      ),
    );
  }

  _makeMessageText(text) {
    return Text(
      text,
      style: TextStyle(
        color: NOMAL_COLOR,
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
        fontFamily: "Burmese",
      ),
    );
  }

  _makeDateText(text) {
    return Text(
      text,
      style: TextStyle(
        color: NOMAL_COLOR,
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
        fontFamily: "Burmese",
      ),
    );
  }

  _getLeftName(Message msg) {
    if (msg.from.id == SHOP_ID) {
      return msg.from.name;
    } else {
      return msg.to.name;
    }
  }

  _getRightName(Message msg) {
    if (msg.from.id != SHOP_ID) {
      return msg.from.name;
    } else {
      return msg.to.name;
    }
  }
}
