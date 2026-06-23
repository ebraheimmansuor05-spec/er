import 'package:go_router/go_router.dart';

void castomnaveget(context, String path) {
  GoRouter.of(context).push(path);
}

void castomreplesmantnaveget(context, String path) {
  GoRouter.of(context).pushReplacement(path);
}
