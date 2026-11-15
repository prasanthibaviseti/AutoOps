file { '/var/www':
  ensure => directory,
  owner  => 'root',
  group  => 'root',
  mode   => '0755',
}

file { '/var/www/html':
  ensure  => directory,
  owner   => 'root',
  group   => 'root',
  mode    => '0755',
  require => File['/var/www'],
}

file { '/var/www/html/index.html':
  ensure  => file,
  source  => 'file:///home/prabha/AutoOps/web/index.html',
  owner   => 'root',
  group   => 'root',
  mode    => '0644',
  require => File['/var/www/html'],
}
