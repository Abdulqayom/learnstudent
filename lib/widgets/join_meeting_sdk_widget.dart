// ignore_for_file: unused_element, must_be_immutable

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class JoinMeetingWithSdkWidget extends StatefulWidget {
  String meetingId;
  String meetingPass;
  String meetingClientKey;
  String meetingClientSecret;
  String? meetingInviteLink;

  JoinMeetingWithSdkWidget({
    required this.meetingId,
    required this.meetingPass,
    required this.meetingClientKey,
    required this.meetingClientSecret,
    this.meetingInviteLink,
    super.key,
  });

  @override
  State<JoinMeetingWithSdkWidget> createState() =>
      _JoinMeetingWithSdkWidgetState();
}

class _JoinMeetingWithSdkWidgetState extends State<JoinMeetingWithSdkWidget> {
  bool _launchFailed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _openMeetingLink();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Join Meeting'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                _launchFailed
                    ? 'Unable to open the Zoom link automatically.'
                    : 'Opening the Zoom meeting link...',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _openMeetingLink,
                child: Text(_launchFailed ? 'Try Again' : 'Open Link'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Uri get _meetingUri {
    final inviteLink = widget.meetingInviteLink?.trim();
    final inviteUri =
        inviteLink == null || inviteLink.isEmpty ? null : Uri.tryParse(inviteLink);

    if (inviteUri != null && inviteUri.hasScheme) {
      return inviteUri;
    }

    return Uri.https(
      'us05web.zoom.us',
      '/j/${widget.meetingId}',
      {'pwd': widget.meetingPass},
    );
  }

  Future<void> _openMeetingLink() async {
    final didLaunch = await launchUrl(
      _meetingUri,
      mode: LaunchMode.externalApplication,
    );

    if (!mounted) {
      return;
    }

    if (didLaunch) {
      setState(() {
        _launchFailed = false;
      });
      return;
    }

    setState(() {
      _launchFailed = true;
    });
    _showSnackBar(context);
  }

  void _showSnackBar(BuildContext context) {
    final snackBar = SnackBar(
      content: const Text('Unable to open the meeting link'),
      action: SnackBarAction(
        label: 'Close',
        onPressed: () {},
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
