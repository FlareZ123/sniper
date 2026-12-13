// Fixed maximum-sibling geometry: exact 6,7,8 upper-level signed support test.
#define main primitive_five_main
#include "primitive_five30.cpp"
#undef main
#include <chrono>
struct Rec { U key; uint32_t ids; };
struct Item { int s; U key; F pos,neg; };
void enumerate(const std::vector<Item>& t,U Q,int k,int i,int pos,Rec a,std::vector<Rec>& out){
 if(pos==k){out.push_back(a);return;}
 for(int j=i;j<=(int)t.size()-(k-pos);j++){
  assert(j<128);
  enumerate(t,Q,k,j+1,pos+1,{plus(a.key,t[j].key,Q),a.ids|(uint32_t(j)<<(8*pos))},out);
  enumerate(t,Q,k,j+1,pos+1,{minus(a.key,t[j].key,Q),a.ids|(uint32_t(j|128)<<(8*pos))},out);
 }
}
std::vector<Rec> make_records(const std::vector<Item>& t,U Q,int k){
 U n=1;for(int j=1;j<=k;j++)n=n*(t.size()+1-j)/j;n<<=k;
 std::vector<Rec> v;v.reserve(n);enumerate(t,Q,k,0,0,{},v);assert(v.size()==n);
 std::sort(v.begin(),v.end(),[](auto a,auto b){return a.key<b.key;});
 std::cout<<"RECORDS "<<k<<' '<<n<<'\n'<<std::flush;return v;
}
bool disjoint(uint32_t a,uint32_t b,int k,int l){
 for(int i=0;i<k;i++)for(int j=0;j<l;j++)if(((a>>(8*i))&127)==((b>>(8*j))&127))return false;
 return true;
}
F product(const std::vector<Item>& t,uint32_t a,int k){F v=one();for(int i=0;i<k;i++){int j=(a>>(8*i))&255;v=mul(v,j&128?t[j&127].neg:t[j].pos);}return v;}
void print(const std::vector<Item>& t,uint32_t a,int k){for(int i=0;i<k;i++){int j=(a>>(8*i))&255;std::cout<<' '<<(j&128?-t[j&127].s:t[j].s);}}
void check(const std::vector<Item>& t,U Q,const std::vector<Rec>& a,const std::vector<Rec>& b,int k,int l){
 // The two sorted lists meet at either 0+0 or complementary positive keys.
 U raw=0,distinct=0,exact=0;int shift=powmod(41,10,121);
 auto compare=[&](size_t i,size_t ie,size_t j,size_t je){
  raw+=U(ie-i)*(je-j);
  for(size_t x=i;x<ie;x++)for(size_t y=j;y<je;y++)if(disjoint(a[x].ids,b[y].ids,k,l)){
   ++distinct;F v=mul(product(t,a[x].ids,k),product(t,b[y].ids,l));
   if(sigma(v,shift)==v){++exact;if(exact<=10){std::cout<<"EXACT "<<k+l;print(t,a[x].ids,k);print(t,b[y].ids,l);std::cout<<'\n';}}
  }
 };
 size_t az=0,bz=0;while(az<a.size()&&a[az].key==0)++az;while(bz<b.size()&&b[bz].key==0)++bz;
 compare(0,az,0,bz);
 size_t i=az,j=b.size();while(i<a.size()&&j>bz){
  U x=a[i].key,y=b[j-1].key;W s=W(x)+y;
  if(s<Q){++i;continue;}if(s>Q){--j;continue;}
  size_t ie=i+1,jb=j-1;while(ie<a.size()&&a[ie].key==x)++ie;while(jb>bz&&b[jb-1].key==y)--jb;
  compare(i,ie,jb,j);i=ie;j=jb;
 }
 std::cout<<"DONE "<<k+l<<' '<<raw<<' '<<distinct<<' '<<exact<<'\n'<<std::flush;
}
int main(int argc,char**argv){
 int maxk=argc>1?atoi(argv[1]):8;assert(maxk>=6&&maxk<=8);
 Z order;mpz_ui_pow_ui(order.get_mpz_t(),41,110);order-=1;Z suborder;mpz_ui_pow_ui(suborder.get_mpz_t(),41,10);suborder-=1;
 assert(powmod(41,110,121)==1);for(int d:{55,22,10})assert(powmod(41,d,121)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 std::array<F,20> base;for(int j=0;j<20;j++){
  F u=mon(1,powmod(20,j,41)),den=add(one(),u,-1),num=add(one(),u);
  base[j]=mul(num,power(den,order-1));assert(mul(base[j],den)==num);
 }
 std::vector<Char> chars;U Q=1;for(U q:{38570071ULL,5914591ULL,18701ULL}){chars.push_back(makechar(q,order,suborder,base));assert(W(Q)*q<((W)1<<64));Q*=q;}
 std::array<int,L> frob;frob.fill(-1);int x=1;for(int k=0;k<110;k++){assert(frob[x]==-1);frob[x]=k;x=x*41%121;}assert(x==1);
 std::vector<Item> t;for(int s=1;s<=119;s++)if(s%11){int e=1089-s,r=e%121,j=e%20;assert(frob[r]>=0);W crt=0;std::array<U,3> logs{};
  for(int k=0;k<3;k++){auto& c=chars[k];U log=mulmod(c.logs[j],powmod(41,frob[r],c.q),c.q);logs[k]=log;U z=Q/c.q;crt=(crt+W(log)*z*powmod(z%c.q,c.q-2,c.q))%Q;}
  U key=(U)crt;for(int k=0;k<3;k++)assert(key%chars[k].q==logs[k]);F val=sigma(base[j],r),iv=sigma(base[(j+10)%20],r),u=mon(r,powmod(20,j,41));assert(mul(val,add(one(),u,-1))==add(one(),u)&&mul(val,iv)==one());t.push_back({s,key,val,iv});
 }assert(t.size()==109);
 auto a=make_records(t,Q,3);check(t,Q,a,a,3,3);
 if(maxk>6){auto b=make_records(t,Q,4);check(t,Q,a,b,3,4);if(maxk>7)check(t,Q,b,b,4,4);}
}
