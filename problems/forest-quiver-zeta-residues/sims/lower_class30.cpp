// Full-group scalar classification for even lower-level lengths through 10.
#define main lower_level_main
#include "lower_level30.cpp"
#undef main
#include <numeric>
#include <set>
Char makefull(U q,U p0,U order,const std::array<F,20>& base){
 assert(prime(p0)&&order%q==0);U tmp=q;while(tmp%p0==0)tmp/=p0;assert(tmp==1);
 U e=order/q;F g;bool got=false;
 for(int a=1;a<p&&!got;a++)for(int b=1;b<p&&!got;b++){
  g=power(add(mon(1,a),mon(0,b)),e);if(power(g,q/p0)!=one())got=true;
 }assert(got&&power(g,q)==one());
 U m=1;while(m*m<q)++m;std::unordered_map<F,U,Hash> table;table.reserve(m*2);F cur=one();
 for(U k=0;k<m;k++){assert(table.emplace(cur,k).second);cur=mul(cur,g);}
 F step=power(g,q-m%q);Char ans{q,{}};
 for(int j=0;j<20;j++){
  F v=power(base[j],e),w=v;bool found=false;for(U i=0;i<=m;i++){
   auto it=table.find(w);if(it!=table.end()){U z=(i*m+it->second)%q;assert(power(g,z)==v);ans.logs[j]=z;found=true;break;}w=mul(w,step);
  }assert(found);
 }
 for(int j=0;j<10;j++)assert((ans.logs[j]+ans.logs[j+10])%q==0);
 std::cout<<"CHAR "<<q;for(U x:ans.logs)std::cout<<' '<<x;std::cout<<'\n'<<std::flush;return ans;
}
U invmod(U a,U m){for(U j=1;j<m;j++)if(mulmod(a,j,m)==1)return j;assert(false);return 0;}
int main(int argc,char**argv){
 int maxk=argc>1?atoi(argv[1]):10;assert(maxk>=2&&maxk<=10&&maxk%2==0);
 U order=1;for(int i=0;i<10;i++)order*=41;--order;U Q=order/40;
 assert(order%40==0&&powmod(41,10,11)==1&&powmod(41,5,11)!=1&&powmod(41,2,11)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 std::array<F,20> base;for(int j=0;j<20;j++){
  F u=mon(1,powmod(20,j,41)),den=add(one(),u,-1),num=add(one(),u);
  base[j]=mul(num,power(den,order-1));assert(mul(base[j],den)==num);
 }
 std::vector<Char> chars;U checked=1;
 for(auto [q,p0]:std::vector<std::pair<U,U>>{{16,2},{3,3},{25,5},{7,7},{11,11},{61,61},{4111,4111},{579281,579281}}){
  assert(std::gcd(checked,q)==1);chars.push_back(makefull(q,p0,order,base));checked*=q;
 }assert(checked==order);
 std::array<int,L> frob;frob.fill(-1);int x=1;for(int k=0;k<10;k++){assert(frob[x]==-1);frob[x]=k;x=x*41%11;}assert(x==1);
 std::vector<Type> types;std::vector<F> vals;for(int r=1;r<=5;r++)for(int j=0;j<20;j++){
  W crt=0;std::vector<U> logs;for(auto& c:chars){U log=mulmod(c.logs[j],powmod(41,frob[r],c.q),c.q);logs.push_back(log);U z=order/c.q;crt=(crt+W(log)*z*invmod(z%c.q,c.q))%order;}
  U key=(U)crt;for(size_t k=0;k<chars.size();k++)assert(key%chars[k].q==logs[k]);types.push_back({r,j,key});
  F val=sigma(base[j],r),u=mon(r,powmod(20,j,41));assert(mul(val,add(one(),u,-1))==add(one(),u));vals.push_back(val);
 }assert(types.size()==100);
 std::set<std::vector<int>> distributions;
 auto tid=[](int r,int j){r=mod(r,11);j=mod(j,20);assert(r!=0);if(r>5){r=11-r;j=mod(-j,20);}return 20*(r-1)+j;};
 for(int r=1;r<=5;r++)for(int j=0;j<4;j++){
  std::vector<int> v;for(int a=0;a<5;a++)v.push_back(tid(r,j+4*a));
  int t=tid(5*r,5*j);v.push_back(20*(t/20)+(t%20+10)%20);std::sort(v.begin(),v.end());
  U sum=0;for(int i:v)sum=plus(sum,types[i].key,order);assert(sum==0||sum==order/2);distributions.insert(v);
 }
 std::cout<<"DISTRIBUTIONS "<<distributions.size()<<'\n';
 for(int k=2;k<=maxk;k+=2){int n=k/2;std::vector<Rec> a,b;enumerate(types,order,n-1,0,Rec{},0,a);enumerate(types,order,n,0,Rec{},0,b);
  auto expected=[](int n){U r=1;for(int i=1;i<=n;i++)r=r*(99+i)/i;return r;};assert(a.size()==expected(n-1)&&b.size()==expected(n));
  std::sort(b.begin(),b.end(),[&](auto x,auto y){return x.key%Q<y.key%Q;});
  U hits=0,plusone=0,minusone=0,other=0,queries=0;std::array<U,40> hist{};
  std::set<std::vector<int>> irreducible,unexplained;std::array<U,11> sizes{};
  for(int f=0;f<20;f++)for(auto& z:a){U target=minus(0,plus(types[f].key,z.key,order)%Q,Q);++queries;auto it=std::lower_bound(b.begin(),b.end(),target,[&](const Rec& a,U b){return a.key%Q<b;});
   for(;it!=b.end()&&it->key%Q==target;++it){U key=plus(plus(types[f].key,z.key,order),it->key,order);assert(key%Q==0);++hits;++hist[key/Q];
    std::array<int,50> c{};auto put=[&](int i){c[10*(i/20)+i%10]+=(i%20<10?1:-1);};put(f);for(int i=0;i<n-1;i++)put(z.ids[i]);for(int i=0;i<n;i++)put(it->ids[i]);
    std::vector<int> v;for(int i=0;i<50;i++)for(int j=0;j<abs(c[i]);j++)v.push_back(20*(i/10)+i%10+(c[i]<0?10:0));std::sort(v.begin(),v.end());++sizes[v.size()];
    if(!v.empty()){irreducible.insert(v);if(!distributions.count(v))unexplained.insert(v);}
    if(key==0)++plusone;else if(key==order/2)++minusone;else{
     ++other;if(other<=5){F v=vals[f];for(int i=0;i<n-1;i++)v=mul(v,vals[z.ids[i]]);for(int i=0;i<n;i++)v=mul(v,vals[it->ids[i]]);for(int i=1;i<D;i++)assert(v[i]==0);assert(v[0]!=1&&v[0]!=40&&v[0]!=0);std::cout<<"OTHER "<<k<<' '<<f<<' '<<(int)v[0];for(int i=0;i<n-1;i++)std::cout<<' '<<(int)z.ids[i];for(int i=0;i<n;i++)std::cout<<' '<<(int)it->ids[i];std::cout<<'\n';}
    }
   }
  }
  std::cout<<"EVEN "<<k<<' '<<order<<' '<<a.size()<<' '<<b.size()<<' '<<queries<<' '<<hits<<' '<<plusone<<' '<<minusone<<' '<<other<<'\n'<<std::flush;
  std::cout<<"RESIDUAL "<<k<<' '<<irreducible.size()<<' '<<unexplained.size();for(int i=0;i<=10;i++)if(sizes[i])std::cout<<' '<<i<<':'<<sizes[i];std::cout<<'\n';
  for(auto& v:unexplained){std::cout<<"NEW";for(int i:v)std::cout<<' '<<i;std::cout<<'\n';}
  std::cout<<"HIST";for(int i=0;i<40;i++)if(hist[i])std::cout<<' '<<i<<':'<<hist[i];std::cout<<'\n'<<std::flush;
 }
}
