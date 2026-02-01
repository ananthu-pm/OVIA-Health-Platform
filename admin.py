from flask import *
from database import *

admin=Blueprint('admin',__name__)

@admin.route('/adminhome')
def adminhome():
	return render_template('adminhome.html')

@admin.route('/admin_view_phc', methods=['post','get'])
def admin_view_phc():
	data={}
	if 'action' in request.args:
		action=request.args['action']
		login_id=request.args['login_id']
	else:
		action=None
	if action=='update':
		q="update login set user_type='phc' where login_id='%s'"%(login_id)
		update(q)
		return redirect(url_for('admin.admin_view_phc'))
	if action=='delete':
		q="delete from login where login_id='%s'"%(login_id)
		delete(q)
		qd="delete from phc where login_id='%s'"%(login_id)
		delete(qd)
		return redirect(url_for('admin.admin_view_phc'))
	q="select * from phc inner join login using(login_id)"
	data['view']=select(q)
	return render_template('admin_view_phc.html',data=data)

@admin.route('/admin_edit_phc', methods=['post','get'])
def admin_edit_phc():
	data={}
	phc_id=request.args['phc_id']
	q="select * from phc where phc_id='%s'"%(phc_id)
	data['up']=select(q)

	if 'update' in request.form:
		name=request.form['name']
		place=request.form['place']
		email=request.form['email']
		phone=request.form['phone']
		pincode=request.form['pincode']
		q="update phc set name='%s',place='%s',email='%s',phone='%s',pincode='%s' where phc_id='%s'"%(name,place,email,phone,pincode,phc_id)
		update(q)
		flash("Update successful")
		return redirect(url_for('admin.admin_view_phc'))
	return render_template('admin_edit_phc.html',data=data)

@admin.route('/admin_view_ashaworker', methods=['post','get'])
def admin_view_ashaworker():
	data={}
	if 'action' in request.args:
		action=request.args['action']
		ashaworker_id=request.args['ashaworker_id']
		login_id=request.args['login_id']
		if action=='delete':
			q="delete from login where login_id='%s'"%(login_id)
			delete(q)
			q="delete from ashaworker where ashaworker_id='%s'"%(ashaworker_id)
			delete(q)
			flash("Delete successful")
			return redirect(url_for('admin.admin_view_ashaworker'))

	q="select ashaworker.*,phc.name,ashaworker.email as asha_email,phc.name as phc_name from ashaworker inner join phc using(phc_id)"
	data['view']=select(q)
	return render_template('admin_view_ashaworker.html',data=data)

@admin.route('/admin_edit_ashaworker', methods=['post','get'])
def admin_edit_ashaworker():
	data={}
	ashaworker_id=request.args['ashaworker_id']
	q="select * from ashaworker where ashaworker_id='%s'"%(ashaworker_id)
	data['up']=select(q)

	if 'update' in request.form:
		fname=request.form['fname']
		lname=request.form['lname']
		place=request.form['place']
		phone=request.form['phone']
		email=request.form['email']
		q="update ashaworker set fname='%s',lname='%s',place='%s',a_phone='%s',email='%s' where ashaworker_id='%s'"%(fname,lname,place,phone,email,ashaworker_id)
		update(q)
		flash("Update successful")
		return redirect(url_for('admin.admin_view_ashaworker'))
	return render_template('admin_edit_ashaworker.html',data=data)

@admin.route('/admin_view_pregnantladies')
def admin_view_pregnantladies():
	data={}
	q="select pregnant_ladies.*,health.doc_name,pregnant_ladies.place,pregnant_ladies.email from pregnant_ladies inner join health using(health_id)"
	data['view']=select(q)
	return render_template('admin_view_pregnantladies.html',data=data)

@admin.route('/admin_view_doctor', methods=['post','get'])
def admin_view_doctor():
	data={}
	if 'action' in request.args:
		action=request.args['action']
		health_id=request.args['health_id']
		login_id=request.args['login_id']
		if action=='delete':
			q="delete from login where login_id='%s'"%(login_id)
			delete(q)
			q="delete from health where health_id='%s'"%(health_id)
			delete(q)
			flash("Delete successful")
			return redirect(url_for('admin.admin_view_doctor'))

	q="select health.*,phc.name as phc_name,health.email as doc_email from health inner join phc using(phc_id)"
	data['view']=select(q)
	return render_template('admin_view_doctor.html',data=data)

@admin.route('/admin_edit_doctor', methods=['post','get'])
def admin_edit_doctor():
	data={}
	health_id=request.args['health_id']
	q="select * from health where health_id='%s'"%(health_id)
	data['up']=select(q)

	if 'update' in request.form:
		name=request.form['name']
		place=request.form['place']
		phone=request.form['phone']
		email=request.form['email']
		pincode=request.form['pincode']
		q="update health set doc_name='%s',place='%s',h_phone='%s',email='%s',h_pincode='%s' where health_id='%s'"%(name,place,phone,email,pincode,health_id)
		update(q)
		flash("Update successful")
		return redirect(url_for('admin.admin_view_doctor'))
	return render_template('admin_edit_doctor.html',data=data)
@admin.route('admin_logout')
def admin_logout():
	return redirect(url_for('public.home'))