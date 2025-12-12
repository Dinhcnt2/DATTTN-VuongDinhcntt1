using System.ComponentModel.DataAnnotations;

namespace day03.Models
{
    public class Account
    {
        [Key]
        public int Id { get; set; }
        [
            Display(Name ="full name"),
            Required(ErrorMessage ="full name khong duoc de trong"),
            MinLength(6,  ErrorMessage ="Ho ten it nhat 6 ki tu"),
            MaxLength(20, ErrorMessage ="Ho ten toi da 20 ki tu")
            ]
        public String fullName { get; set; }
        [
            Display(Name = "Dia chi email"),
            Required(ErrorMessage ="Dia chi email khong duoc de trong"),
            EmailAddress(ErrorMessage ="Email chua dung dinh dang"),

        ]
        public String Email  { get; set; }
        [Display(Name = "Số điện thoại")]
        [DataType(DataType.PhoneNumber)]
        [Required(ErrorMessage = "Số điện thoại không được để trống")]
        [RegularExpression(@"^(0|\+84)[0-9]{9}$",
         ErrorMessage = "Số điện thoại không đúng định dạng-(xxx)-xxx-xxxx")]
        public String Phone { get; set; }
        [
            Display(Name = "Địa chỉ thường trú"),
            Required(ErrorMessage ="Địa chỉ không được để trống")]
            [StringLength(35,ErrorMessage ="Số điện thoại không được để trống")
         ]
        public String Andress { get; set; }
        [
            Display(Name="Ảnh đại điện")

         ]
        public String Avatar { get; set; }
        [
            Display(Name="Ngày sinh")]
        [Required(ErrorMessage ="Ngày sinh không được để trống")]
        [DataType(DataType.Date)]
        public DateTime Birthday { get; set; }
        [
           Display(Name="Giới tính")
         ]
        public String Gender  { get; set; }
        [
                Display(Name ="Mật khẩu")]
        [DataType(DataType.Password)]
        [
            MinLength(6, ErrorMessage ="mật khẩu ít nhất 6 kí tự")
            ]
        public String Password  { get; set; }
        [
        Display(Name="Link fb cá nhân")]
        [
            Required(ErrorMessage ="Link fb cá nhân không được để trống")
            ]
        [
            Url(ErrorMessage = "Url phải đúng định dạng http hoặc https, tên miền vd :https://www.facebook.com/share/1AHsPXHBxH/ Vương Định")
            ]
        public String Facebook { get; set; }
    }
}
