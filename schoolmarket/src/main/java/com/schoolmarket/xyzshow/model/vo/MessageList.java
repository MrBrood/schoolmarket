package com.schoolmarket.xyzshow.model.vo;


import com.schoolmarket.xyzshow.model.XyzMessage;
import com.schoolmarket.xyzshow.model.XyzUser;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@NoArgsConstructor
@ToString
public class MessageList {

    private XyzMessage message;

    private XyzUser user;
}
