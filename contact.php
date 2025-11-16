<?php require_once 'header.php' ?>
<head>
	<title>Contact - <?php echo $settingbring['setting_title']; ?></title>
</head>
<div class="container">
	<div class="clearfix"></div>
	<div class="lines"></div>
</div>
<div class="container">
	<div class="row">
	</div>
	<div class="title-bg">
		<div class="title">Contact</div>
	</div>
	<div class="row">
		<div class="col-md-4">
			<p class="page-content" style="white-space: nowrap;">
			<b>We’re Delighted to Assist You!</b><br><br>
				At Royale Grandeur, we take pride in offering unparalleled luxury experiences.<br> 
				Whether you need details about our premium products, have a special request, or simply want to explore our offerings, we are here to help.
			</p>
			<ul class="contact-widget">
				<a href="tel:+919876543210"><li class="fphone"><?php echo $settingbring['setting_tel']; ?></li></a>
				<a href="tel:+912268078282"><li class="fmobile"><?php echo $settingbring['setting_gsm']; ?></li></a>
				<a href="mailto:example@example.com"><li class="fmail lastone"><?php echo $settingbring['setting_mail']; ?></li></a>
			</ul>
			<br>
			<p class="page-content" style="white-space: nowrap;">
				Our dedicated team is committed to providing personalized service that reflects the elegance and sophistication of our brand.<br>
				From helping you choose the perfect product to addressing any inquiries, we ensure a seamless and satisfying experience.
			</p>
			<p class="page-content" style="white-space: nowrap;">
				<b>Why Choose Royale Grandeur?</b><br><br>
				Our legacy of excellence is built on delivering not just luxurious products, but also exceptional customer care.<br> 
				We aim to create an unforgettable journey for each of our clients, and we welcome your queries with the highest level of professionalism.<br><br>
				Let us be a part of your luxury lifestyle.
			</p>
			
		</div>
		<div class="col-md-7 col-md-offset-1">
			<!-- Google Maps - Go to the bottom of the page to change settings and map location. -->
			<div id="googlemaps" class="google-map google-map-footer">
				<iframe
				width="100%"
				height="100%"
				frameborder="0" style="border:0"
				src="https://www.google.com/maps/embed/v1/place?key=<?php echo $settingbring['setting_goooglemap']; ?>
				&q=<?php echo $settingbring['setting_adress']; ?>" allowfullscreen>
			</iframe>
		</div>
	</div>
</div>
<!-- <div class="title-bg">
	<div class="title">Contact Form</div>
</div>
<div class="qc">
	<form action="http://www.domain.com.tr/folder/mailphp/mail.php" method="POST" role="form">
		<div class="form-group">
			<label for="name">Name Surname<span>*</span></label>
			<input type="text" name="namesurname" class="form-control" id="name">
		</div>
		<div class="form-group">
			<label for="email">Mail<span>*</span></label>
			<input type="email" name="email" class="form-control" id="email">
		</div>
		<div class="form-group">
			<label for="text">Message<span>*</span></label>
			<textarea name="mesaj" class="form-control" id="text"></textarea>
		</div>
		<?php 
		$n1=rand(10,30);
		$n2=rand(0,10);
		$total=$n1+$n2;
		?>
		<input type="hidden" value="<?php echo $total; ?>" name="total">
		<div class="form-group">
			<label for="name">Answer?<span>*</span></label>
			<input type="text" name="process"  placeholder="<?php echo $n1." + ".$n2. " = ?";  ?>" class="form-control" id="process">
		</div>
		<button type="submit" class="btn btn-default btn-red btn-sm">Send</button>
	</form>
</div> -->
<div class="spacer"></div>
</div>

<?php require_once 'footer.php' ?>