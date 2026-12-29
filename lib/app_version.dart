const appVersionName = '0.1.76';
const appVersionBuild = 77;

const appChangeLog = <AppChangeLogEntry>[
  AppChangeLogEntry(
    version: '0.1.76',
    build: 77,
    changesRu: [
      'Календарь → «Новая пауза / блок» → причина «Отпуск»: один день, неделя, 2 недели или свои даты. Эти дни закрыты для записи и вычитаются из остатка отпуска.',
      'Отпуск виден в календаре. Нажмите на него, чтобы убрать один день или весь период: дни вернутся в остаток.'
    ],
    changesEs: [
      'Calendario → «Nueva pausa / bloqueo» → motivo «Vacaciones»: un día, una semana, 2 semanas u otras fechas. Esos días no admiten reservas y se descuentan de los días disponibles.',
      'Las vacaciones se ven en el calendario. Tócalas para quitar un día o todo el periodo: los días vuelven al saldo.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.75',
    build: 76,
    changesRu: [
      'Страница сотрудника: переключатель «Сегодня / Этот месяц». За сегодня видно, сколько заработал сотрудник, а владельцу — ещё сколько заплатили клиентки и сколько осталось салону.'
    ],
    changesEs: [
      'Ficha de la empleada: selector «Hoy / Este mes». En «Hoy» se ve lo que gana la empleada y, para la dueña, también lo facturado y lo que queda al salón.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.74',
    build: 75,
    changesRu: [
      'Страница сотрудника: видно, сколько заработано сегодня. Считаются оплаченные визиты, которые уже начались.'
    ],
    changesEs: [
      'Ficha de la empleada: se ve lo ganado hoy. Cuentan las visitas cobradas que ya han empezado.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.73',
    build: 74,
    changesRu: [
      'Запись: показывается настоящая цена для клиентки (со скидкой или изменённая в чеке), как в истории заказов. Если она отличается от прайса, рядом видна цена по прайсу.'
    ],
    changesEs: [
      'Reserva: se muestra el precio real de la clienta (con descuento o cambiado en el recibo), igual que en el historial. Si es distinto de la tarifa, se ve también la tarifa.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.72',
    build: 73,
    changesRu: [
      'Клиенты: при поиске страница больше не перезагружается после каждой буквы, клавиатура не закрывается.'
    ],
    changesEs: [
      'Clientes: al buscar, la página ya no se recarga con cada letra y el teclado no se cierra.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.71',
    build: 72,
    changesRu: [
      'Касса: на главном экране видны суммы по Bizum и переводам, в фильтре способов оплаты появились «Bizum» и «Перевод».',
      'Закрытие кассы: если закрыть не получилось, причина показывается прямо в окне над кнопкой.'
    ],
    changesEs: [
      'Caja: la pantalla principal muestra los totales de Bizum y transferencia, y el filtro de método de pago incluye «Bizum» y «Transferencia».',
      'Cierre de caja: si no se puede cerrar, el motivo aparece en la propia ventana, encima del botón.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.70',
    build: 71,
    changesRu: [
      'Календарь: нажмите на блок «Пауза» — паузу можно сдвинуть раньше или позже (кнопки −30/−15/+15/+30 мин или выбор времени) либо убрать на этот день, чтобы вписать ещё одну клиентку. Меняется только этот день, постоянная пауза в настройках остаётся. Сотрудница может менять только свою паузу.',
      'Если новая пауза попадает на существующую запись, приложение предупредит.'
    ],
    changesEs: [
      'Calendario: toca el bloque «Pausa» para moverla antes o después (botones −30/−15/+15/+30 min o elegir hora) o quitarla ese día y hacer hueco a otra clienta. Solo cambia ese día; la pausa fija del horario se mantiene. Cada empleada solo puede cambiar su propia pausa.',
      'Si la nueva pausa coincide con una reserva, la app avisa.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.69',
    build: 70,
    changesRu: [
      'Касса → «Расходы из кассы»: кнопка «− Расход» — сумма, на что потрачено, категория и фото чека (камера или галерея, необязательно). Список расходов дня, итог «Расходы» и «Наличные к сдаче» = наличные − расходы; при закрытии кассы расходы вычитаются из ожидаемой наличности.',
      'Сотрудница видит и может удалить только свои расходы, пока касса дня не закрыта.',
      'При переносе записи салоном (новая дата или время) клиентке уходит WhatsApp «было → стало». В форме редактирования — переключатель «Сообщить клиенту в WhatsApp».'
    ],
    changesEs: [
      'Caja → «Gastos de caja»: botón «− Gasto» con importe, en qué se ha gastado, categoría y foto del ticket (cámara o galería, opcional). Lista de gastos del día, total «Gastos» y «Efectivo a entregar» = efectivo − gastos; el cierre de caja descuenta los gastos del efectivo esperado.',
      'Cada empleada ve y puede eliminar solo sus gastos mientras la caja del día no esté cerrada.',
      'Si el salón mueve una cita a otra fecha u hora, la clienta recibe un WhatsApp «antes → ahora». En la edición de la reserva hay un interruptor «Avisar al cliente por WhatsApp».'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.68',
    build: 69,
    changesRu: [
      'История записей клиента: действующие записи сверху, отменённые — серые и ниже них (внутри одного дня).',
      'Календарь → режим отменённых (значок с крестиком) → кнопка «Изменённые»: перенесённые записи, смена мастера, услуги или длительности — было → стало, кто и когда.',
      'В истории клиента изменённые записи помечены «✎ изменена», в карточке — кнопка «История изменений».'
    ],
    changesEs: [
      'Historial del cliente: las reservas vigentes arriba; las canceladas en gris y debajo (dentro del mismo día).',
      'Calendario → modo canceladas (icono con la cruz) → botón «Modificadas»: reservas movidas o con cambio de especialista, servicio o duración — antes → ahora, quién y cuándo.',
      'En el historial del cliente las reservas cambiadas llevan «✎ modificada» y la ficha tiene «Historial de cambios».'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.67',
    build: 68,
    changesRu: [
      'При переносе записи из визита с несколькими услугами теперь спрашивает: перенести только эту услугу или весь визит целиком.'
    ],
    changesEs: [
      'Al mover una reserva de una cita con varios servicios, ahora pregunta si se mueve solo esta o toda la cita.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.66',
    build: 67,
    changesRu: [
      'Убрано всплывающее окно о новой записи, которое перекрывало низ экрана и мешало работать сразу после создания записи. Уведомление по-прежнему приходит в шторку уведомлений.'
    ],
    changesEs: [
      'Quitado el aviso emergente de nueva reserva que tapaba la parte baja de la pantalla justo después de crear una reserva. La notificación sigue llegando a la barra de notificaciones.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.65',
    build: 66,
    changesRu: [
      'Исправлено: «Модифицирована» показывалась у записей, которые на самом деле никто не трогал — срабатывала на автоматические действия системы (авто-подтверждение присутствия, автозакрытие прошедших записей). Теперь показывает только настоящее изменение сотрудником или клиентом.'
    ],
    changesEs: [
      'Arreglado: "Modificada el" aparecía en reservas que nadie había tocado — se disparaba con acciones automáticas del sistema (auto-confirmación de asistencia, cierre automático de reservas pasadas). Ahora solo refleja un cambio real hecho por el personal o el cliente.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.64',
    build: 65,
    changesRu: [
      'В карточке записи теперь также видно, когда она была изменена в последний раз (для действующих записей).'
    ],
    changesEs: [
      'La ficha de la reserva ahora también muestra cuándo se modificó por última vez (para reservas activas).'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.63',
    build: 64,
    changesRu: [
      'В карточке записи теперь видно, когда она была создана, а для отменённых — когда и когда отменена.'
    ],
    changesEs: [
      'La ficha de la reserva ahora muestra cuándo se creó, y si está anulada, cuándo se anuló.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.62',
    build: 63,
    changesRu: [
      'Исправлено: переключатель «Требовать предоплату» в форме записи сбрасывался обратно при выборе или создании клиента, даже если его уже отключили вручную — из-за этого запись без предоплаты могла сама отмениться через 30 минут.'
    ],
    changesEs: [
      'Arreglado: el interruptor «Requerir prepago» del formulario de reserva volvía a activarse al elegir o crear un cliente, aunque se hubiera desactivado a mano — por eso una reserva pensada sin prepago podia cancelarse sola a los 30 minutos.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.61',
    build: 62,
    changesRu: [
      'Лист ожидания: добавлена опция «Любой сотрудник» — можно не привязываться к конкретному мастеру.'
    ],
    changesEs: [
      'Lista de espera: nueva opción «Cualquiera» para no limitarse a un empleado concreto.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.60',
    build: 61,
    changesRu: [
      'В карточке записи — кнопка «Сменить услугу»: предоплата переносится на новую услугу, ничего отменять и заводить заново не нужно.',
      'Если новая услуга дороже — сразу открывается ссылка на доплату; если дешевле — показывается, что разницу нужно вернуть вручную.',
      'Записи с сайта (без участия салона) теперь выделяются красным цветом в календаре, остальные — зелёным.'
    ],
    changesEs: [
      'Nuevo botón «Cambiar servicio» en la ficha de la reserva: el prepago se traslada al nuevo servicio sin cancelar ni crear una reserva nueva.',
      'Si el nuevo servicio es más caro se abre el enlace de pago de la diferencia; si es más barato, se avisa de que hay que devolverla manualmente.',
      'Las reservas que llegan solas desde la web ahora se ven en rojo en el calendario; el resto, en verde.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.58',
    build: 59,
    changesRu: [
      'Фото теперь можно добавлять и при редактировании уже созданной записи, не только при её создании.',
      'Исправлен выбор зоны при смене мастера в форме редактирования: больше нельзя выбрать зону, где мастер не работает.'
    ],
    changesEs: [
      'Ahora se pueden añadir fotos también al editar una reserva ya creada, no solo al crearla.',
      'Arreglada la selección de zona al cambiar de empleado en el formulario de edición.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.57',
    build: 58,
    changesRu: [
      'Пауза в календаре: добавлено поле «Заметка» (с кем встреча, что за обед, детали болезни), заметка видна на блоке и в карточке.',
      'Причины паузы переведены: Встреча, Болезнь, Обед.'
    ],
    changesEs: [
      'Pausa en el calendario: nuevo campo «Nota» (con quién es la reunión, detalles), visible en el bloque y en la ficha.',
      'Motivos de pausa traducidos.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.56',
    build: 57,
    changesRu: [
      'Перевод карточки записи: статус, источник, оплата, даты и длительность на русском.',
      'Срок предоплаты скрывается, когда предоплата уже внесена.'
    ],
    changesEs: [
      'Ficha de la reserva traducida: estado, origen, pago, fechas y duración.',
      'El límite de prepago se oculta cuando el prepago ya está realizado.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.55',
    build: 56,
    changesRu: [
      'Несколько услуг одного клиента теперь отдельными записями подряд, с одной общей предоплатой.',
      'В записи показана сумма предоплаты в евро.',
      'Мастера могут работать с фото клиентов, услугами, зонами и листом ожидания; общая выручка салона скрыта.'
    ],
    changesEs: [
      'Varios servicios de un cliente ahora son reservas separadas seguidas, con un solo prepago común.',
      'La reserva muestra el importe del prepago en euros.',
      'El personal puede gestionar fotos de clientes, servicios, zonas y lista de espera; la facturación total del salón queda oculta.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.54',
    build: 55,
    changesRu: [
      'Даты с отменами: сначала новые, смена сортировки стрелкой и страницы по 10 дат.'
    ],
    changesEs: [
      'Fechas con canceladas: más recientes primero, orden reversible y páginas de 10 fechas.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.53',
    build: 54,
    changesRu: [
      'Восстановление открывает обычную форму редактирования заказа, без отдельного окна.',
      'В форме редактирования доступны свободные слоты и повторная проверка перед сохранением.'
    ],
    changesEs: [
      'Restauración desde el formulario habitual de edición, sin una ventana independiente.',
      'Horas disponibles en el editor y comprobación antes de guardar.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.52',
    build: 53,
    changesRu: [
      'Компактный режим отмен: даты и список в одну строку, подсказку можно скрыть навсегда.',
      'Восстановление отменённой записи с выбором сотрудника, новой даты и времени.'
    ],
    changesEs: [
      'Modo de canceladas compacto; fechas y lista en una fila y ayuda ocultable.',
      'Restauración de reservas canceladas con especialista, nueva fecha y hora.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.51',
    build: 52,
    changesRu: [
      'В календаре появился режим отменённых записей с фильтрами и просмотром карточек.',
      'Пересекающиеся отмены доступны также в списке.'
    ],
    changesEs: [
      'Modo de reservas canceladas en el calendario, con filtros y consulta de fichas.',
      'Las canceladas superpuestas están disponibles también en una lista.'
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.50',
    build: 51,
    changesRu: [
      'В списке выбора клиента теперь показывается номер телефона.',
      'Профили сотрудников отмечены значком 👩‍💼, чтобы их нельзя было перепутать с клиентами.',
      'Точные дубли записей Treatwell больше не создают повторные WhatsApp-напоминания.',
    ],
    changesEs: [
      'La selección de clientes ahora muestra el número de teléfono.',
      'Los perfiles del personal llevan el icono 👩‍💼 para diferenciarlos de los clientes.',
      'Los duplicados exactos de Treatwell ya no generan avisos repetidos por WhatsApp.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.49',
    build: 50,
    changesRu: [
      'Кнопки −15 и +15 встроены прямо в строку длительности карточки заказа в календаре — открывать редактирование не нужно.',
      'После сохранения занятый интервал заказа в календаре пересчитывается.',
    ],
    changesEs: [
      'Los botones −15 y +15 están directamente en la duración de la ficha de reserva, sin abrir la edición.',
      'Al guardar se recalcula el intervalo ocupado en el calendario.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.48',
    build: 49,
    changesRu: [
      'В форме заказа добавлена отдельная заметная кнопка «Уменьшить на 15 мин» рядом с кнопкой добавления времени.',
      'Итоговую длительность услуги нельзя уменьшить ниже 15 минут.',
      'Раздел уведомлений в настройках переименован в «Пуш-уведомления».',
    ],
    changesEs: [
      'El formulario incluye botones visibles para reducir o añadir 15 minutos.',
      'La duración final del servicio nunca puede ser inferior a 15 minutos.',
      'La sección de avisos se llama ahora «Notificaciones push».',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.47',
    build: 48,
    changesRu: [
      'В карточке оплаченного заказа добавлена кнопка «Фактура на предоплату».',
      'Фактура создаётся только на внесённую сумму и позволяет указать данные фактического плательщика.',
      'Данные плательщика не изменяют имя и профиль клиентки.',
    ],
    changesEs: [
      'La reserva con señal pagada incluye el botón «Factura del prepago».',
      'La factura usa solo el importe anticipado y permite indicar los datos del pagador real.',
      'Los datos del pagador no modifican el nombre ni el perfil de la clienta.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.46',
    build: 47,
    changesRu: [
      'После успешной предоплаты повторная ссылка блокируется, чтобы не списать деньги дважды.',
      'В карточке заказа показывается понятное объяснение, что предоплата уже внесена.',
    ],
    changesEs: [
      'Después de un prepago correcto se bloquea otro enlace para evitar un cobro duplicado.',
      'La ficha de la reserva explica claramente que el prepago ya está realizado.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.45',
    build: 46,
    changesRu: [
      'Клиент видит расходы только за текущую неделю и месяц; сумма за всю историю скрыта.',
      'Автоматические награды убраны из клиентского кабинета, скидку назначает салон.',
      'В клиентской записи добавлен поиск услуги по нескольким буквам.',
      'Клиенты без предоплаты получают подтверждённую запись без платёжного окна и автоотмены.',
      'Сотрудник видит только свою карточку и личный заработок, а также может открыть и закрыть кассу без общей выручки.',
    ],
    changesEs: [
      'El cliente ve el gasto de la semana y del mes, sin el total histórico.',
      'Los premios automáticos se retiraron del portal del cliente; el salón decide los descuentos.',
      'La reserva del cliente permite buscar servicios escribiendo varias letras.',
      'Los clientes exentos de prepago reciben la reserva confirmada sin ventana de pago ni cancelación automática.',
      'El empleado solo ve su ficha y sus ganancias, y puede usar y cerrar la caja sin ver la facturación total.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.44',
    build: 45,
    changesRu: [
      'Добавлены отдельные переключатели для каждого вида уведомлений приложения.',
      'Можно независимо включать новые записи, отмены, переносы, смену мастера, предоплаты и напоминания за 24 и 2 часа.',
      'При нажатии на уведомление приложение открывает нужную запись в календаре.',
    ],
    changesEs: [
      'Se añadieron interruptores independientes para cada tipo de aviso de la aplicación.',
      'Se pueden configurar nuevas reservas, cancelaciones, cambios, especialista, prepagos y recordatorios de 24 y 2 horas.',
      'Al pulsar un aviso, la aplicación abre la reserva correspondiente en el calendario.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.43',
    build: 44,
    changesRu: [
      'Исправлены перепутанные имена и WhatsApp-телефоны клиентов из старого импорта.',
      'Список клиентов загружается страницами по 10 записей и больше не подвешивает приложение.',
      'Поиск, фильтры и сортировка клиентов работают по всей базе на сервере.',
      'Сайт напоминает новым клиентам указать настоящее имя и не принимает номер телефона вместо имени.',
    ],
    changesEs: [
      'Se corrigieron nombres y teléfonos de WhatsApp intercambiados en una importación anterior.',
      'La lista de clientes carga páginas de 10 registros para evitar bloqueos.',
      'La búsqueda, los filtros y el orden se aplican a toda la base de datos en el servidor.',
      'La web recuerda a los clientes nuevos que indiquen su nombre y no acepta un teléfono como nombre.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.42',
    build: 43,
    changesRu: [
      'Интерфейс управления уведомлениями WhatsApp полностью переведён; тексты шаблонов сохранены на испанском.',
      'В настройках появился отдельный раздел уведомлений приложения с кнопками включения и выключения.',
      'Владелец и администратор получают уведомления обо всех новых записях, сотрудники — о своих.',
    ],
    changesEs: [
      'La interfaz de gestión de WhatsApp sigue el idioma de la aplicación; los textos de las plantillas permanecen en español.',
      'Los ajustes incluyen una sección separada para activar o desactivar los avisos de la aplicación.',
      'Propietario y administrador reciben avisos de todas las reservas nuevas; cada empleado recibe las suyas.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.41',
    build: 42,
    changesRu: [
      'Сотрудники сами могут взять день отпуска и поставить себе обед прямо в приложении.',
      'Штриховку нерабочего времени в календаре можно снять одним нажатием, чтобы поработать сверх графика.',
      'Касса открыта для сотрудников: можно выставлять счета и закрывать кассу, но общую выручку и данные Stripe видит только Анна.',
    ],
    changesEs: [
      'Los empleados ya pueden pedir su propio día de vacaciones y poner su hora de comida desde la app.',
      'Se puede liberar de un toque el horario bloqueado del calendario para trabajar fuera de turno.',
      'La caja está disponible para el equipo: pueden facturar y cerrar caja, pero el total del día y Stripe solo los ve Anna.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.40',
    build: 41,
    changesRu: [
      'В настройках появился статус уведомлений и кнопка их включения.',
      'Время услуги можно не только увеличить, но и сократить шагом 15 минут; минимум — 15 минут.',
    ],
    changesEs: [
      'Los ajustes muestran el estado de los avisos y permiten activarlos.',
      'La duración del servicio se puede aumentar o reducir en pasos de 15 minutos; mínimo 15 minutos.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.39',
    build: 40,
    changesRu: [
      'Уведомления работнику о новых записях с именем клиента, датой, временем и услугами.',
      'Нажатие на уведомление открывает нужную запись в календаре.',
    ],
    changesEs: [
      'Avisos al empleado sobre nuevas reservas con cliente, fecha, hora y servicios.',
      'Al pulsar el aviso se abre la reserva correspondiente en el calendario.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.38',
    build: 39,
    changesRu: [
      'После установки Android показывает понятную кнопку «Открыть».',
    ],
    changesEs: [
      'Android muestra un boton claro para abrir la aplicacion tras instalar.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.37',
    build: 38,
    changesRu: [
      'Контрольный выпуск для системного возврата после установки.',
    ],
    changesEs: [
      'Version de comprobacion del retorno tras la instalacion.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.36',
    build: 37,
    changesRu: [
      'Системный установщик возвращает пользователя прямо в приложение.',
    ],
    changesEs: [
      'El instalador del sistema devuelve al usuario directamente a la aplicacion.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.35',
    build: 36,
    changesRu: [
      'Перезапуск после обновления адаптирован для ограничений Android 14–16.',
    ],
    changesEs: [
      'Reinicio tras actualizar adaptado a las restricciones de Android 14–16.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.34',
    build: 35,
    changesRu: [
      'Установка продолжается автоматически после выдачи разрешения.',
      'Приложение повторно запускается после успешного обновления.',
    ],
    changesEs: [
      'La instalacion continua automaticamente despues del permiso.',
      'La aplicacion vuelve a abrirse despues de actualizarse.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.33',
    build: 34,
    changesRu: [
      'Шкала календаря продлена до 21:00.',
    ],
    changesEs: [
      'La escala del calendario se amplio hasta las 21:00.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.32',
    build: 33,
    changesRu: [
      'Автоматическая проверка обновлений при запуске.',
      'Защищённое скачивание APK с проверкой SHA-256.',
      'Установка обновлений и ручная проверка из настроек.',
    ],
    changesEs: [
      'Comprobacion automatica de actualizaciones al iniciar.',
      'Descarga protegida del APK con verificacion SHA-256.',
      'Instalacion y comprobacion manual desde los ajustes.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.31',
    build: 32,
    changesRu: [
      'Поиск клиентов, услуг и сотрудников при добавлении в лист ожидания.',
      'Текущая версия и история изменений добавлены в настройки.',
    ],
    changesEs: [
      'Busqueda de clientes, servicios y empleados al anadir a la lista de espera.',
      'Version actual e historial de cambios en los ajustes.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.30',
    build: 31,
    changesRu: [
      'Анна может создавать записи вручную вне рабочего графика.',
      'Добавление в лист ожидания из приложения.',
      'Дата или период ожидания, желаемое время и комментарий.',
    ],
    changesEs: [
      'Reservas manuales fuera del horario de trabajo.',
      'Alta en la lista de espera desde la aplicacion.',
      'Fecha o periodo, horario deseado y comentario.',
    ],
  ),
  AppChangeLogEntry(
    version: '0.1.29',
    build: 30,
    changesRu: [
      'Красная линия текущего времени в календаре.',
      'Чёрные деления календаря по 15 минут.',
      'Поиск услуг, отпускные сотрудников и серый цвет оплаченных заказов.',
    ],
    changesEs: [
      'Linea roja de la hora actual en el calendario.',
      'Divisiones negras cada 15 minutos.',
      'Busqueda de servicios, vacaciones y reservas pagadas en gris.',
    ],
  ),
];

class AppChangeLogEntry {
  const AppChangeLogEntry({
    required this.version,
    required this.build,
    required this.changesRu,
    required this.changesEs,
  });

  final String version;
  final int build;
  final List<String> changesRu;
  final List<String> changesEs;
}
