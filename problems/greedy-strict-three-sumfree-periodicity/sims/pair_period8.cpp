// Exact period exclusions from the distinct-pair sumset of a certified prefix.
#define main generator_main
#include "three_online8.cpp"
#undef main
int main(int argc,char**argv){
  if(argc!=4){std::cerr<<"usage: pair_period8 prefix.bin log2B max_period\n";return 2;}
  int e=std::stoi(argv[2]);require(e>=6&&e<=28,"exponent");size_t B=1ull<<e,N=2*B;size_t lim=std::stoull(argv[3]);require(lim<N,"max period");
  std::ifstream f(argv[1],std::ios::binary);require(bool(f),"prefix");std::vector<u64>C(B/64),Q(N/64);u32 x=0,last=0;size_t count=0;
  while(f.read(reinterpret_cast<char*>(&x),4)){require(x>last,"term order");last=x;if(x>=B)break;set(C,x);count++;}
  require(count>=3,"term count");A32 a(N);
  #pragma omp parallel for schedule(static)
  for(size_t j=0;j<N;j++)a.p[j]=(j<B&&bit(C,j))?ONE:0;
  ntt(a.p,N,false);
  // In-place update must read untouched source spectrum: descending indices,
  // since A(x^2)[j] = Ahat[j>>1]. Within a block no source is overwritten.
  for(size_t j=N;j-->0;)a.p[j]=sub(mul(a.p[j],a.p[j]),a.p[j>>1]);
  ntt(a.p,N,true);
  #pragma omp parallel for schedule(static)
  for(size_t w=0;w<N/64;w++){u64 m=0;for(size_t j=w*64;j<(w+1)*64;j++)if(a.p[j])m|=1ull<<(j&63);Q[w]=m;}
  size_t first=0,miss=0,largest=0;
  #pragma omp parallel for schedule(dynamic,1024) reduction(+:miss) reduction(max:largest)
  for(size_t p=1;p<=lim;p++){size_t j=p;while(j<N&&!bit(Q,j))j+=p;if(j>=N){miss++;largest=std::max(largest,p);}}
  for(size_t p=1;p<=lim;p++){size_t j=p;while(j<N&&!bit(Q,j))j+=p;if(j>=N){first=p;break;}}
  std::cout<<"B="<<B<<" terms="<<count<<" period_limit="<<lim<<" ruled_out="<<lim-miss<<" unresolved="<<miss<<" first_unresolved="<<first<<" last_unresolved="<<largest<<"\n";
  if(first){std::cout<<"First unresolved periods:";size_t printed=0;for(size_t p=first;p<=lim&&printed<25;p++){size_t j=p;while(j<N&&!bit(Q,j))j+=p;if(j>=N){std::cout<<" "<<p;printed++;}}std::cout<<"\n";}
}
