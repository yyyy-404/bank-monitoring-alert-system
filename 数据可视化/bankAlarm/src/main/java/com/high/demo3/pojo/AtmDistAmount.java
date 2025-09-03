package com.high.demo3.pojo;

import com.sun.tools.corba.se.idl.IncludeGen;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.Column;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class AtmDistAmount {
    @Column(name="time_stamp")
    private String timestamp;

    @Column(name="amountLevel")
    private String amountLevel;

    private Integer total;
}
