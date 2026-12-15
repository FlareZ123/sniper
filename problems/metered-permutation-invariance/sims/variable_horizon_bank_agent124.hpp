// Included after the A83 literal row engine. No change to its projection.
// Statewise variable horizons: immutable on-disk seed, one bit per state,
// directed dyadic coefficient recurrence, and exact signed anchor penalty.
struct VariableBank{
 static constexpr uint64_t SCALE=UINT64_C(1)<<32;
 struct Fiber{int p,S;uint64_t off,wordoff,size;};
 struct Ratio{
  uint64_t a=0,b=1;bool have=false;
  void add(uint64_t x,uint64_t y){
   assert(x&&y);
   if(!have||(sgn>0?x*b>a*y:x*b<a*y)){a=x;b=y;have=true;}
  }
  void merge(const Ratio &r){if(r.have)add(r.a,r.b);}
 };
 bool active=false,passed=false;
 int seed_h=-1,seedfd=-1;
 uint64_t coeff=SCALE,penalty=SCALE,total=0,covered=0;
 int64_t emptymax=0;
 vector<Fiber> fibers;
 vector<uint64_t> flags;
 static void io(int f,bool write,void *data,size_t bytes,uint64_t off){
  char *p=static_cast<char*>(data);
  while(bytes){
   size_t chunk=min<size_t>(bytes,1u<<30);
   ssize_t z=write?pwrite(f,p,chunk,off_t(off)):pread(f,p,chunk,off_t(off));
   if(z<0&&errno==EINTR)continue;
   if(z<=0){perror("variable bank io");abort();}
   p+=z;bytes-=z;off+=z;
  }
 }
 void start(int h){
  assert(!active&&!passed&&seedfd<0&&A>0&&D>0);
  seed_h=h;char path[]="/tmp/agent124-bank-XXXXXX";
  seedfd=mkstemp(path);assert(seedfd>=0);assert(unlink(path)==0);
  uint64_t bytes=0,words=0;
  for(int p=fullonly?t:0;p<=t;p++)for(int S=0;S<(1<<p);S++){
   auto &v=layers[p][S];if(v.empty())continue;
   uint64_t sz=v.size();
   fibers.push_back({p,S,bytes,words,sz});
   io(seedfd,true,v.data(),sz*sizeof(V),bytes);
   bytes+=sz*sizeof(V);words+=(sz+63)/64;total+=sz;
  }
  assert(total&&words);flags.assign(words,0);
  assert(fdatasync(seedfd)==0);
  posix_fadvise(seedfd,0,0,POSIX_FADV_DONTNEED);
  posix_fadvise(seedfd,0,0,POSIX_FADV_RANDOM);
  emptymax=int64_t(SCALE)*decode(layers[0][0][0]);
  active=true;
  printf("BANK start seed=%d full=%d total=%llu bytes=%llu flags=%llu\n",h,int(fullonly),
    (unsigned long long)total,(unsigned long long)bytes,(unsigned long long)(words*8));
  fflush(stdout);
 }
 void finish(){
  if(seedfd>=0){assert(close(seedfd)==0);seedfd=-1;}
  active=false;vector<uint64_t>().swap(flags);vector<Fiber>().swap(fibers);
 }
 ~VariableBank(){finish();}
 void observe(int h,int d){
  assert(active&&h>seed_h&&d>0);
  // Recursive directed rounding, not independent rounding of the exact products.
  __uint128_t num=(__uint128_t)coeff*uint64_t(d)*uint64_t(D);
  if(sgn<0)num+=uint64_t(A)-1;
  num/=uint64_t(A);
  assert(num>0&&num<=uint64_t(INT64_MAX)/CAP);
  coeff=uint64_t(num);
  uint64_t newly=0,uniform=0;Ratio extreme;
#pragma omp parallel reduction(+:newly,uniform)
  {
   constexpr uint64_t CHUNK=UINT64_C(1)<<18;
   vector<V> old(CHUNK);Ratio local;
#pragma omp for schedule(dynamic,1)
   for(size_t j=0;j<fibers.size();j++){
    const Fiber &f=fibers[j];const auto &v=layers[f.p][f.S];
    assert(v.size()==f.size);
    for(uint64_t k=0;k<f.size;k+=CHUNK){
     uint64_t m=min(CHUNK,f.size-k);
     io(seedfd,false,old.data(),m*sizeof(V),f.off+k*sizeof(V));
     for(uint64_t i=0;i<m;i++){
      uint64_t a=uint64_t(sgn*decode(v[k+i])),b=uint64_t(sgn*decode(old[i]));
      assert(a>0&&b>0&&a<=CAP&&b<=CAP);
      local.add(a,b);
      bool ok=sgn>0?coeff*a>=SCALE*b:coeff*a<=SCALE*b;
      if(ok){
       uniform++;
       uint64_t &word=flags[f.wordoff+(k+i)/64],mask=UINT64_C(1)<<((k+i)%64);
       if(!(word&mask)){word|=mask;newly++;}
      }
     }
    }
    posix_fadvise(seedfd,off_t(f.off),off_t(f.size*sizeof(V)),POSIX_FADV_DONTNEED);
   }
#pragma omp critical
   extreme.merge(local);
  }
  covered+=newly;assert(covered<=total&&uniform<=total&&extreme.have);
  printf("BANK progress seed=%d horizon=%d coeff=%llu covered=%llu total=%llu uniform=%llu\n",
   seed_h,h-seed_h,(unsigned long long)coeff,(unsigned long long)covered,
   (unsigned long long)total,(unsigned long long)uniform);
  if(covered==total){
   // g uses horizons 0..j-1; the current endpoint provides coverage only.
   // For full-only bank, the gate uses the delayed empty prefix instead.
   assert(penalty>0&&sgn*emptymax>0);
   printf("BANK PASS seed=%d end=%d rate=%d/%d full=%d scale=%llu penalty=%llu empty_num=%llu\n",
    seed_h,h,A,D,int(fullonly),(unsigned long long)SCALE,
    (unsigned long long)penalty,(unsigned long long)(sgn*emptymax));
   fflush(stdout);passed=true;finish();return;
  }
  uint64_t ratio=coeff*extreme.a/extreme.b;
  if(sgn>0&&coeff*extreme.a%extreme.b)ratio++;
  assert(ratio>0);
  penalty=sgn>0?max(penalty,ratio):min(penalty,ratio);
  emptymax=max(emptymax,int64_t(coeff)*decode(layers[0][0][0]));
  fflush(stdout);
 }
};
