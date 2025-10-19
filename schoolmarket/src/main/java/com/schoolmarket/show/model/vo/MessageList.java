package com.schoolmarket.show.model.vo;


import com.schoolmarket.show.model.XyzMessage;
import com.schoolmarket.show.model.XyzUser;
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
