@extends("app.layout.auth")

@push("page_title") Login @endpush

@push('style')
@endpush

@section('content')
<form action="{{route('login-submit')}}" method="post" autocomplete="off">@csrf
    <label class="should-validate form-control" for="phone">
        <p>Mobile Number</p>
        <div>
            <iconify-icon width="21" icon="icon-park-twotone:phone"></iconify-icon>
            <p>+234</p>
            <input validate="true" placeholder="Enter your phone number" type="number" name="phone" placeholder="Phone Number">

        </div>
        <p>Enter password Please</p>
    </label>

    <label class="should-validate form-control" for="password">
        <p>Password</p>
        <div>
            <iconify-icon width="21" icon="mingcute:lock-line"></iconify-icon>
            <input validate="true" placeholder="Enter your password" type="password" name="password">
        </div>
        <p>Wrong password</p>
    </label>

    <button type="submit" class="btn-submit">Login</button>
</form>
@endsection

@push('script')
<script src="{{ asset(themes('js/validate-form.js')) }}"></script>
<script src="{{ asset(themes('js/preloader.js')) }}"></script>
@endpush