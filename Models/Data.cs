namespace lab2.Models
{
    public class Data
    {
        public static List<People> GetPeople()
        {
            return new List<People>
        {
            new People
            {
                Id = 1,
                Name = "Nguyễn Văn A",
                Email = "vana@gmail.com",
                Phone = "0901234567",
                Address = "Hà Nội",
                Avatar = "avatar1.jpg",
                Birthday = new DateTime(2000, 1, 15),
                Bio = "Sinh viên CNTT",
                Gender = 1
            },
            new People
            {
                Id = 2,
                Name = "Trần Thị B",
                Email = "thib@gmail.com",
                Phone = "0912345678",
                Address = "Hải Phòng",
                Avatar = "avatar2.jpg",
                Birthday = new DateTime(1999, 6, 20),
                Bio = "Thiết kế đồ họa",
                Gender = 0
            },
            new People
            {
                Id = 3,
                Name = "Lê Văn C",
                Email = "levanc@gmail.com",
                Phone = "0923456789",
                Address = "Đà Nẵng",
                Avatar = "avatar3.jpg",
                Birthday = new DateTime(2001, 9, 10),
                Bio = "Lập trình web",
                Gender = 1
            },
            new People
            {
                Id = 4,
                Name = "Phạm Thị D",
                Email = "phamd@gmail.com",
                Phone = "0934567890",
                Address = "TP. Hồ Chí Minh",
                Avatar = "avatar4.jpg",
                Birthday = new DateTime(2002, 12, 5),
                Bio = "Yêu thích công nghệ",
                Gender = 0
            }
        };
        }
        public static People GetPeopleById(int id)
        {
            return GetPeople().FirstOrDefault(x => x.Id == id);
        }
    }
}
