package com.bank.DTO;

public class AdminDEtailsDto 
{
	private int id;
	private String emailid;
	private String password;
	private String role;
	
	public AdminDEtailsDto()
	{
		
	}

	public AdminDEtailsDto(int id, String emailid, String password, String role) {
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
		return "AdminDEtailsDto [id=" + id + ", emailid=" + emailid + ", password=" + password + ", role=" + role + "]";
	}

}
