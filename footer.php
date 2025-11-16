<div class="f-widget"><!--footer Widget-->
		<div class="container">
			<div class="row">
				<div class="col-md-4"><!--footer twitter widget-->
					<div class="title-widget-bg">
						<div class="title-widget">Twitter Updates</div>
					</div>
					<ul class="tweets">
						<li>Check out this great themeforest item for you
						'Simpler Landing' <a href="https://x.com/?lang=en"  target="_blank"> twitter</a>
						<span>2 hours ago</span></li>
						<li class="lastone">Check out this great themeforest item for you
						'Simpler Landing' <a href="https://x.com/?lang=en"  target="_blank"> twitter </a>
						<span>2 hours ago</span></li>
					</ul>
					<div class="clearfix"></div>
					<a href="https://x.com/?lang=en"  target="_blank" class="btn btn-default btn-follow"><i class="fa fa-twitter fa-2x"></i><div>Follow us on twitter</div></a>
				</div><!--footer twitter widget-->
				<div class="col-md-4"><!--footer newsletter widget-->
					<div class="title-widget-bg">
						<div class="title-widget">Newsletter Signup</div>
					</div>
					<div class="newsletter">
						<p>
						Get exclusive deals and be the first to know about new releases! Sign up for our newsletter today!						</p>
						</p>
						<form role="form">
							<div class="form-group">
								<label>Your Email address</label>
								<input type="email" class="form-control newstler-input" id="exampleInputEmail1" placeholder="Enter email">
								<a href="register.php" class="btn btn-default btn-red btn-sm">Sign Up</a>
							</div>
						</form>
					</div>
				</div><!--footer newsletter widget-->
				<div class="col-md-4"><!--footer contact widget-->
					<div class="title-widget-bg">
						<div class="title-widget-cursive">Shopping</div>
					</div>
					<ul class="contact-widget">
					<a href="tel:+919876543210"><li class="fphone"><?php echo $settingbring['setting_tel']; ?></li></a>
					<a href="tel:+912268078282"><li class="fmobile"><?php echo $settingbring['setting_gsm']; ?></li></a>
					<a href="mailto:example@example.com"><li class="fmail lastone"><?php echo $settingbring['setting_mail']; ?></li></a>
					</ul>
				</div><!--footer contact widget-->
			</div>
			<div class="spacer"></div>
		</div>
	</div><!--footer Widget-->
	<div class="footer"><!--footer-->
		<div class="container">
			<div class="row">
				<div class="col-md-9">
					<ul class="footermenu"><!--footer nav-->
						<li><a href="index.php">Home</a></li>
						<li><a href="basket.php">My Cart</a></li>
						<li><a href="logout.php">Checkout</a></li>
						<li><a href="basket.php">Completed Orders</a></li>
						<li><a href="contact.php">Contact us</a></li>
					</ul><!--footer nav-->
					<div class="f-credit">© 2024 <a href="#"><?php echo $settingbring['setting_author']; ?></a>. All rights reserved. </div>
					<a href="https://www.visa.com" target="_blank"><div class="payment visa"></div></a>
					<a href="https://www.paypal.com" target="_blank"><div class="payment paypal"></div></a>
					<a href="https://www.mastercard.com" target="_blank"><div class="payment mc"></div></a>
					<a href="https://www.contactlesspayments.com" target="_blank"><div class="payment nh"></div></a>
				</div>
				<div class="col-md-3"><!--footer Share-->
					<div class="followon">Follow us on</div>
					<div class="fsoc">
						<a href="https://x.com/?lang=en " target="_blank" class="ftwitter">twitter</a>
						<a href="https://www.facebook.com/" target="_blank" class="ffacebook">facebook</a>
						<a href="https://www.youtube.com/" target="_blank" class="fflickr">youtube</a>
						<a href="http://www.google.com/" target="_blank" class="ffeed">google</a>
						<div class="clearfix"></div>
					</div>
					<div class="clearfix"></div>
				</div><!--footer Share-->
			</div>
		</div>
	</div><!--footer-->
    

    <!-- jQuery (necessary for Bootstrap's JavaScript plugins) -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
    <!-- Include all compiled plugins (below), or include individual files as needed -->
    <script src="bootstrap\js\bootstrap.min.js"></script>
	
	<!-- map -->
    <script type="text/javascript" src="http://maps.google.com/maps/api/js?sensor=false"></script> 
	<script type="text/javascript" src="js\jquery.ui.map.js"></script>
	<script type="text/javascript" src="js\demo.js"></script>
	
	<!-- owl carousel -->
    <script src="js\owl.carousel.min.js"></script>
	
	<!-- rating -->
	<script src="js\rate\jquery.raty.js"></script>
	<script src="js\labs.js" type="text/javascript"></script>
	
	<!-- Add mousewheel plugin (this is optional) -->
	<script type="text/javascript" src="js\product\lib\jquery.mousewheel-3.0.6.pack.js"></script>
	
	<!-- fancybox -->
    <script type="text/javascript" src="js\product\jquery.fancybox.js?v=2.1.5"></script>
	
	<!-- custom js -->
    <script src="js\shop.js"></script>
	</div>
  </body>
</html>