import 'package:flutter/material.dart';

GalleryOrPhotoDialog(
  BuildContext context,
  Function() pickImage,
  Function() takePhoto
) {
  return showDialog(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      title: const Text(
        'Select an option',
        style: TextStyle(
          fontSize: 16
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            pickImage();
          },
          child: const Text(
            'Gallery',
            style: TextStyle(
              color: Colors.black
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            takePhoto();
          },
          child: const Text(
            'Camera',
            style: TextStyle(
              color: Colors.black
            ),
          ),
        )
      ],
    )
  );
}