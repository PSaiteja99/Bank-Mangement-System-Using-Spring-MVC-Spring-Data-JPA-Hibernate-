package com.bank.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="admindetails")
public class AdminDetails 
{
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="id")
	private int id;
	@Column(name="emaild")
	private String emailid;
	@Column(name="password")
	private String password;
	@Column(name="role")
	private String role;
	
	public AdminDetails()
	{
		
	}
	public AdminDetails(int id, String emailid, String password, String role) {
		super();
		this.id = id;
		this.emailid = emailid;
		this.password = password;
		this.role = role;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getEmailid() {
		return emailid;
	}
	public void setEmailid(String emailid) {
		this.emailid = emailid;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	@Override
	public String toString() {
		return "AdminDetails [id=" + id + ", emailid=" + emailid + ", password=" + password + ", role=" + role + "]";
	}
	
	
	

}
