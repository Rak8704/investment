<div class="hide modal2" id="notificationModal">
    <div>
        <div style="background-image: url('{{ asset(themes('img/auth.jpg')) }}');" class="title">
            <p>Message</p>
            <p>Notification</p>
        </div>
        <div class="content">
            {!! $setting->about !!}

            <p class="insist">
                Click below to join the telegra group and get feedback on time
            </p>

            <div>
                <button class="join" onclick="window.location.href = '{{ $setting->telegram }}'">
                    Join the official channel
                </button>

                <button target-id="notificationModal" role="close-modal2" class="ok">Ok</button>
            </div>
        </div>
    </div>
</div>

@push('script')
@endpush