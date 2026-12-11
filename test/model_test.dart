import 'package:flutter_test/flutter_test.dart';
import 'package:user_api_provider/models/post.dart';
import 'package:user_api_provider/models/user.dart';

void main() {
  test('User.fromJson memetakan seluruh field termasuk address dan company', () {
    final user = User.fromJson({
      'id': 1,
      'name': 'Leanne Graham',
      'username': 'Bret',
      'email': 'Sincere@april.biz',
      'address': {
        'street': 'Kulas Light',
        'suite': 'Apt. 556',
        'city': 'Gwenborough',
        'zipcode': '92998-3874',
        'geo': {'lat': '-37.3159', 'lng': '81.1496'},
      },
      'phone': '1-770-736-8031 x56442',
      'website': 'hildegard.org',
      'company': {
        'name': 'Romaguera-Crona',
        'catchPhrase': 'Multi-layered client-server neural-net',
        'bs': 'harness real-time e-markets',
      },
    });

    expect(user.name, 'Leanne Graham');
    expect(user.initial, 'L');
    expect(user.address.city, 'Gwenborough');
    expect(user.address.geo.lat, '-37.3159');
    expect(user.company.name, 'Romaguera-Crona');
  });

  test('Post.fromJson memetakan field postingan', () {
    final post = Post.fromJson({
      'userId': 1,
      'id': 1,
      'title': 'sunt aut facere',
      'body': 'quia et suscipit',
    });

    expect(post.userId, 1);
    expect(post.id, 1);
    expect(post.title, 'sunt aut facere');
    expect(post.body, 'quia et suscipit');
  });
}
