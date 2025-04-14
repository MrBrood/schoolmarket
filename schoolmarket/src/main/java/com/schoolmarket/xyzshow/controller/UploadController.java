package com.schoolmarket.xyzshow.controller;

import com.schoolmarket.xyzshow.common.CommonStatus;
import com.schoolmarket.xyzshow.common.JsonReturn;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@Slf4j
@Controller
public class UploadController {


    @ResponseBody
    @RequestMapping("/upload")
    public JsonReturn uplaod(HttpServletRequest req, @RequestParam("smfile") MultipartFile file, Model model){
        //1. 接受上传的文件  @RequestParam("file") MultipartFile file
        try {
            //2.根据时间戳创建新的文件名，这样即便是第二次上传相同名称的文件，也不会把第一次的文件覆盖了
            String fileName = System.currentTimeMillis() + file.getOriginalFilename();

            //3.获取本项目的绝对存放路径 C:\Users\kugua\Desktop\test\schoolmarket-idea\
            String property = System.getProperty("user.dir");
            //4.拼接项目内图片存放路径+图片名
            String destFileName = property + "\\src\\main\\resources\\xyz\\picture\\"+ fileName;

            //5.该目录可能不存在，存放前触发一次生成目录操作
            File destFile = new File(destFileName);
            destFile.getParentFile().mkdirs();
            //5.把浏览器上传的文件复制到希望的位置
            file.transferTo(destFile);
            //6.把文件名放在model里，以便后续显示用
            Map<String ,Object> map = new HashMap<>();
            map.put("url",destFileName);
            map.put("fileName",fileName);
            return JsonReturn.success(map);
        } catch (IOException e) {
            e.printStackTrace();
        }
        return JsonReturn.fail(CommonStatus.FAULT);
    }
}
