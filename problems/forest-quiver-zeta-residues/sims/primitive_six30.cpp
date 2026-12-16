// Complete six-upper-factor classification, half-table by global inversion.
#define main primitive_five_main
#include "primitive_five30.cpp"
#undef main
#include <set>
using IDs=std::array<uint16_t,3>;
struct Triple{U key;U ids;};
int inv(int i){return (i/20)*20+(i%20+10)%20;}
IDs inverse(IDs x){for(auto& i:x)i=inv(i);std::sort(x.begin(),x.end());return x;}
U pack(IDs x){return U(x[0])|(U(x[1])<<11)|(U(x[2])<<22);}
IDs unpack(U x){return {(uint16_t)(x&2047),(uint16_t)((x>>11)&2047),(uint16_t)((x>>22)&2047)};}
int main(){
 Z order;mpz_ui_pow_ui(order.get_mpz_t(),41,110);order-=1;Z suborder;mpz_ui_pow_ui(suborder.get_mpz_t(),41,10);suborder-=1;
 assert(powmod(41,110,121)==1);for(int d:{55,22,10})assert(powmod(41,d,121)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 std::array<F,20> base;for(int j=0;j<20;j++){
  F u=mon(1,powmod(20,j,41)),den=add(one(),u,-1),num=add(one(),u);
  base[j]=mul(num,power(den,order-1));assert(mul(base[j],den)==num);
 }
 std::vector<Char> chars;U Q=1;for(U q:{38570071ULL,5914591ULL,18701ULL}){chars.push_back(makechar(q,order,suborder,base));assert(W(Q)*q<((W)1<<64));Q*=q;}
 std::array<int,L> frob;frob.fill(-1);int x=1;for(int k=0;k<110;k++){assert(frob[x]==-1);frob[x]=k;x=x*41%121;}assert(x==1);
 std::vector<Type> types;std::vector<F> vals;std::array<int,L> rid;rid.fill(-1);
 for(int r=1;r<=60;r++)if(r%11){assert(frob[r]>=0);rid[r]=types.size()/20;for(int j=0;j<20;j++){
  W crt=0;std::array<U,3> logs{};for(int k=0;k<3;k++){
   auto& c=chars[k];U log=mulmod(c.logs[j],powmod(41,frob[r],c.q),c.q);logs[k]=log;U z=Q/c.q;crt=(crt+W(log)*z*powmod(z%c.q,c.q-2,c.q))%Q;
  }U key=(U)crt;for(int k=0;k<3;k++)assert(key%chars[k].q==logs[k]);types.push_back({r,j,key});
  F val=sigma(base[j],r),u=mon(r,powmod(20,j,41));assert(mul(val,add(one(),u,-1))==add(one(),u));vals.push_back(val);
 }}assert(types.size()==1100);
 for(int i=0;i<1100;i++)assert(plus(types[i].key,types[inv(i)].key,Q)==0&&mul(vals[i],vals[inv(i)])==one());
 auto typeid_=[&](int r,int j){r=mod(r,121);j=mod(j,20);if(r>60){r=121-r;j=mod(-j,20);}assert(rid[r]>=0);return rid[r]*20+j;};
 std::set<std::array<uint16_t,6>> dist;
 for(int r=1;r<=60;r++)if(r%11)for(int j=0;j<4;j++){
  std::array<uint16_t,6> v{};for(int a=0;a<5;a++)v[a]=typeid_(r,j+4*a);v[5]=inv(typeid_(5*r,5*j));std::sort(v.begin(),v.end());
  U sum=0;F prod=one();for(int i:v){sum=plus(sum,types[i].key,Q);prod=mul(prod,vals[i]);}assert(sum==0&&(prod==one()||prod==mon(0,40)));dist.insert(v);
 }assert(dist.size()==220);
 const U n=types.size(),total=n*(n+1)*(n+2)/6;std::vector<Triple> triples;triples.reserve(total/2);U all=0;
 for(int i=0;i<1100;i++)for(int j=i;j<1100;j++)for(int k=j;k<1100;k++){
  IDs a={(uint16_t)i,(uint16_t)j,(uint16_t)k},b=inverse(a);++all;if(a>b)continue;assert(a!=b);
  U key=plus(plus(types[i].key,types[j].key,Q),types[k].key,Q);if(key>Q/2){key=Q-key;a=b;}triples.push_back({key,pack(a)});
 }assert(all==total&&triples.size()*2==total);
 std::sort(triples.begin(),triples.end(),[](auto a,auto b){return a.key<b.key;});
 std::cout<<"TRIPLES "<<total<<' '<<triples.size()<<'\n'<<std::flush;
 int shift=powmod(41,10,121);U queries=0,raw=0,paired=0,distribution=0,replayed=0,other=0;
 std::set<std::array<uint16_t,6>> exact_dist,exact_other;
 for(int f=0;f<20;f++){
  U before=raw;for(int i=0;i<1100;i++)for(int j=i;j<1100;j++){
   U target=minus(0,plus(plus(types[f].key,types[i].key,Q),types[j].key,Q),Q);++queries;U key=std::min(target,Q-target);if(target==0)key=0;
   auto it=std::lower_bound(triples.begin(),triples.end(),key,[](const Triple& a,U b){return a.key<b;});
   for(;it!=triples.end()&&it->key==key;++it){IDs a=unpack(it->ids);if(target>Q/2)a=inverse(a);int reps=target==0?2:1;
    for(int rep=0;rep<reps;rep++){
     ++raw;std::array<uint16_t,6> v={(uint16_t)f,(uint16_t)i,(uint16_t)j,a[0],a[1],a[2]};std::sort(v.begin(),v.end());
     bool used[6]={};int cancelled=0;for(int k=0;k<6;k++)if(!used[k])for(int l=k+1;l<6;l++)if(!used[l]&&v[l]==inv(v[k])){used[k]=used[l]=true;cancelled+=2;break;}
     if(cancelled==6)++paired;
     else if(dist.count(v)){assert(cancelled==0);++distribution;exact_dist.insert(v);}
     else{++replayed;F p=one();for(int k=0;k<6;k++)if(!used[k])p=mul(p,vals[v[k]]);if(sigma(p,shift)==p){++other;exact_other.insert(v);}}
     if(rep==0&&reps==2)a=inverse(a);
    }
   }
  }std::cout<<"ROW "<<f<<' '<<raw-before<<' '<<paired<<' '<<distribution<<' '<<replayed<<' '<<other<<'\n'<<std::flush;
 }
 for(auto& v:exact_other){std::cout<<"OTHER";for(int i:v)std::cout<<' '<<types[i].r<<','<<types[i].j;std::cout<<'\n';}
 std::cout<<"DONE "<<queries<<' '<<raw<<' '<<paired<<' '<<distribution<<' '<<replayed<<' '<<other<<' '<<exact_dist.size()<<' '<<exact_other.size()<<'\n';
 assert(raw==paired+distribution+replayed);
}
