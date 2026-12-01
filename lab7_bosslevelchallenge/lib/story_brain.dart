import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    Story(
  storyTitle: 'Bạn thuê một căn phòng trọ giá rẻ. Chủ nhà đưa chìa khóa và dặn: "Có một điều, dù nghe thấy tiếng gõ cửa lúc 3 giờ sáng, tuyệt đối đừng mở cửa..."',
  choice1: 'Đồng ý và nhận phòng.',
  choice2: 'Hỏi tại sao không được mở cửa.',
),
Story(
  storyTitle: 'Đúng 3 giờ sáng, bạn nghe thấy ba tiếng gõ cửa. Một giọng nói quen thuộc vang lên: "Mở cửa cho mẹ đi con..." Nhưng mẹ bạn đã mất từ lâu.',
  choice1: 'Mở cửa để xem ai đang gọi.',
  choice2: 'Nằm im và giả vờ ngủ.',
),
Story(
  storyTitle: 'Bạn nhìn qua mắt thần. Bên ngoài không có ai, nhưng tiếng gõ cửa vẫn tiếp tục. Bỗng điện thoại rung lên. Một tin nhắn từ chính số điện thoại của bạn: "ĐỪNG MỞ CỬA. TÔI ĐANG Ở TRONG PHÒNG."',
  choice1: 'Nhắn tin hỏi người đó là ai.',
  choice2: 'Trốn vào nhà vệ sinh.',
),
Story(
  storyTitle: 'Bạn mở điện thoại và nhận được một bức ảnh. Đó là hình bạn đang ngồi trên giường, được chụp từ phía sau lưng. Nhưng trong phòng chỉ có một mình bạn...',
  choice1: 'Quay đầu lại thật nhanh.',
  choice2: 'Nhắm mắt và chạy ra cửa.',
),
Story(
  storyTitle: 'Bạn quay lại. Một người giống hệt bạn đang ngồi trên giường, mỉm cười và nói: "Cuối cùng cũng đến lượt tôi được ra ngoài rồi."',
  choice1: 'Hỏi nó muốn gì.',
  choice2: 'Lao ra khỏi phòng.',
),
Story(
  storyTitle: 'Bạn bước đến gần và nhận ra người kia không có bóng. Nó đứng dậy, tiến lại gần rồi thì thầm: "Cảm ơn vì đã ở đây thay tôi..." Đèn vụt tắt. Sáng hôm sau, chủ nhà mở cửa và thấy bạn vẫn ngồi trên giường, nhưng đôi mắt đã hoàn toàn đen.',
  choice1: 'Chơi lại.',
  choice2: '',
),
Story(
  storyTitle: 'Bạn chạy ra khỏi phòng thành công. Nhưng khi nhìn vào camera điện thoại, bạn thấy một người giống hệt mình vẫn đang đứng trong căn phòng số 13, nhìn theo và mỉm cười. Từ hôm đó, mỗi đêm lúc 3 giờ sáng, điện thoại bạn đều nhận được một tin nhắn: "Đến lượt bạn về nhà rồi..."',
  choice1: 'Chơi lại.',
  choice2: '',
),
  ];

  String getStory() {
    return _storyData[_storyNumber].storyTitle;
  }

  String getChoice1() {
    return _storyData[_storyNumber].choice1;
  }

  String getChoice2() {
    return _storyData[_storyNumber].choice2;
  }

  void nextStory(int choiceNumber) {
    switch (_storyNumber) {
      case 0:
        _storyNumber = (choiceNumber == 1) ? 1 : 2;
        break;
      case 1:
        _storyNumber = (choiceNumber == 1) ? 3 : 3;
        break;
      case 2:
        _storyNumber = (choiceNumber == 1) ? 4 : 6;
        break;
      case 3:
        _storyNumber = (choiceNumber == 1) ? 4 : 4;
        break;
      case 4:
        _storyNumber = (choiceNumber == 1) ? 5 : 5;
        break;
      default:
        restart();
        break;
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool buttonShouldBeVisible() {
    // Nếu đến đoạn kết thúc thì chỉ hiện nút chơi lại
    return _storyNumber < 5;
  }
}
