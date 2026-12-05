#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cassert>
#include <cstdint>
#include <chrono>
using namespace std;using U=__uint128_t;using ll=long long;using A=array<int,25>;using V=array<int,10>;
const int R=39;
int goal;
U ones=0,threes=0,high=0,fives=0;
U plus5(U a,U b){U s=a+b;U m=((s+threes)&high)>>3;return s-5*m;}
U minus5(U a,U b){return plus5(a,plus5(fives-b,0));}
int mod(int x,int p){int r=x%p;return r<0?r+p:r;}
U encode(const A&a){U z=0;for(int i=24;i>=0;i--)z=(z<<4)|a[i];return z;}
array<array<unsigned char,5>,3125> table;
int key(const array<int,5>&t){int k=0;for(int x:t)k=k*5+x;return k;}
void init(){for(int i=0;i<25;i++)ones=(ones<<4)|1;threes=3*ones;high=8*ones;fives=5*ones;
 for(int j=0;j<3125;j++){int t=j;array<unsigned char,5> c;for(int i=0;i<5;i++){c[i]=t%5;t/=5;}array<int,5> s={};for(int i=0;i<5;i++){int u=1;for(int k=0;k<5;k++,u=u*i%5)s[k]=(s[k]+c[i]*u)%5;}table[key(s)]=c;}}
struct Choice{U sig;array<unsigned char,5> c;};
vector<Choice> opt[5];int n[5],tag;A a;int B[5];long long raw=0,valid=0,canon=0,modpass=0,actual=0,filter1=0,filter2=0,filter3=0,filter4=0;
int roots[4][25];int primes[4]={101,151,251,1000000801};
ll pw(ll x,int e,int p){ll a=1;for(;e;e>>=1,x=x*x%p)if(e&1)a=a*x%p;return a;}
void initroots(){for(int j=0;j<4;j++){int p=primes[j];ll w=1;for(int g=2;pw(w,5,p)==1;g++)w=pw(g,(p-1)/25,p);assert(pw(w,25,p)==1&&pw(w,5,p)!=1);roots[j][0]=1;for(int i=1;i<25;i++)roots[j][i]=(ll)roots[j][i-1]*w%p;ll s=0;for(int i=0;i<25;i++)s+=roots[j][i];assert(s%p==0);}}
bool test(const A&v,int j){int p=primes[j];ll F[40]={1};int d=0;for(int x=0;x<25;x++)for(int k=0;k<v[x];k++){d++;for(int i=min(d,R);i>=1;i--)F[i]=(F[i]+F[i-1]*roots[j][x])%p;}return !F[R];}
bool canonical(A a){if(tag==1){for(int u=2;u<25;u++)if(u%5){A b;for(int i=0;i<25;i++)b[(i*u)%25]=a[i];if(b<a)return false;}}else if(tag==3){A b,c;for(int i=0;i<25;i++)b[mod(2-i,25)]=a[i];int s[2]={};for(int j=0;j<2;j++)for(int h=0;h<5;h++)s[j]=(s[j]+h*b[j+5*h])%5;int v=mod(-s[0],5),t=mod(-s[1]-v,5);for(int i=0;i<25;i++)c[mod(i+5*(v+t*(i%5)),25)]=b[i];if(c<a)return false;}return true;}
using Row=array<unsigned char,25>;array<Row,40> F;
void shiftadd(int k,int d,int s){auto &out=F[k];auto &in=F[k-d];for(int y=s;y<25;y++){int z=out[y]+in[y-s];out[y]=z-(z>=25?25:0);}for(int y=0;y<s;y++){int z=out[y]+in[y+25-s];out[y]=z-(z>=25?25:0);}}
void options(int lo,int h,int left,array<unsigned char,5> c,U val,const array<U,5>&cols){if(h==4){c[h]=left;for(int j=0;j<left;j++)val=plus5(val,cols[h]);opt[lo].push_back({val,c});return;}for(int k=0;k<=left;k++){c[h]=k;options(lo,h+1,left-k,c,val,cols);val=plus5(val,cols[h]);}}
struct Hit{U sig;unsigned code;};
vector<Hit>L;int order[5],split;
void collect(int j,U val,unsigned code){if(j==split){L.push_back({val,code});return;}int lo=order[j];for(unsigned k=0;k<opt[lo].size();k++)collect(j+1,plus5(val,opt[lo][k].sig),code|(k<<(6*lo)));}
void emit(unsigned code){A v=a;for(int lo=0;lo<5;lo++){auto &c=opt[lo][(code>>(6*lo))&63].c;for(int h=0;h<5;h++)v[lo+5*h]+=5*c[h];}actual++;if(!test(v,0))return;filter1++;if(!test(v,1))return;filter2++;if(!test(v,2))return;filter3++;if(!test(v,3))return;filter4++;cout<<tag;for(int x:v)cout<<' '<<x;cout<<'\n';}
bool found;
void query(int j,U val,unsigned code,U rhs){if(j==5){U want=minus5(rhs,val);auto it=lower_bound(L.begin(),L.end(),want,[](const Hit&h,U v){return h.sig<v;});for(;it!=L.end()&&it->sig==want;it++){found=true;emit(code|it->code);}return;}int lo=order[j];for(unsigned k=0;k<opt[lo].size();k++)query(j+1,plus5(val,opt[lo][k].sig),code|(k<<(6*lo)),rhs);}
void check(){canon++;F={};F[0][0]=1;int d=0;for(int x=0;x<25;x++)for(int j=0;j<a[x];j++){d++;for(int k=min(d,R);k>=1;k--)shiftadd(k,1,x);}for(int lo=0;lo<5;lo++)for(int j=0;j<B[lo];j++){d+=5;for(int k=min(d,R);k>=5;k--)shiftadd(k,5,5*lo);}assert(d==78);
 A rhs;for(int y=0;y<25;y++){int x=mod(goal-F[R][y],25);assert(x%5==0);rhs[y]=x/5;}
 U target=encode(rhs);
 for(int lo=0;lo<5;lo++){opt[lo].clear();if(!B[lo]){opt[lo].push_back({0,{}});continue;}int E[4][25]={};for(int j=1;j<=4;j++)for(int k=R-j,l=0;k>=0;k-=5,l++)for(int y=0;y<25;y++)E[j-1][y]+= (l%2?-1:1)*F[k][mod(y-5*lo*l,25)];
 array<U,5> cols;for(int h=0;h<5;h++){int x=lo+5*h;A q;for(int y=0;y<25;y++)q[y]=mod(E[0][mod(y-x,25)]+2*E[1][mod(y-2*x,25)]+2*E[2][mod(y-3*x,25)]+E[3][mod(y-4*x,25)],5);cols[h]=encode(q);}options(lo,0,B[lo],{},0,cols);}
 int best=INT32_MAX,mask=0;for(int m=0;m<32;m++){int l=1,r=1;for(int i=0;i<5;i++)(m>>i&1?l:r)*=opt[i].size();if(max(l,r)<best){best=max(l,r);mask=m;}}
 split=0;for(int i=0;i<5;i++)if(mask>>i&1)order[split++]=i;int t=split;for(int i=0;i<5;i++)if(!(mask>>i&1))order[t++]=i;
 L.clear();collect(0,0,0);sort(L.begin(),L.end(),[](const Hit&a,const Hit&b){return a.sig<b.sig;});found=false;query(split,0,0,target);modpass+=found;
}
void leaf(const V&t12,const V&t34){raw++;for(int lo=0;lo<5;lo++){array<int,5> s={n[lo]%5,t12[lo],t12[5+lo],t34[lo],t34[5+lo]};auto &c=table[key(s)];int total=0;for(int h=0;h<5;h++){a[lo+5*h]=c[h];total+=c[h];}if(total>n[lo])return;B[lo]=(n[lo]-total)/5;}valid++;if(canonical(a))check();}
vector<V>K;void rec(const V&t12,V t34,int i){if(i==(int)K.size()){leaf(t12,t34);return;}for(int c=0;c<5;c++){rec(t12,t34,i+1);for(int j=0;j<10;j++)t34[j]=(t34[j]+K[i][j])%5;}}
int main(int argc,char**argv){assert(argc>=3);tag=stoi(argv[1]);goal=stoi(argv[2]);int scalars[3][5]={{18,15,15,15,15},{17,16,15,15,15},{16,16,16,15,15}};copy(scalars[tag-1],scalars[tag-1]+5,n);init();initroots();int count;cin>>count;for(int i=0;i<count;i++){int d;cin>>d;V t12,t34;for(int &x:t12)cin>>x;for(int &x:t34)cin>>x;K.resize(d);for(V &v:K)for(int &x:v)cin>>x;rec(t12,t34,0);if(i%10==0)cerr<<tag<<" rec "<<i<<" raw "<<raw<<" valid "<<valid<<" canon "<<canon<<" mod25 "<<modpass<<" actual "<<actual<<" filters "<<filter1<<' '<<filter2<<' '<<filter3<<' '<<filter4<<'\n';}cerr<<"DONE "<<tag<<" raw "<<raw<<" valid "<<valid<<" canon "<<canon<<" mod25 "<<modpass<<" actual "<<actual<<" filters "<<filter1<<' '<<filter2<<' '<<filter3<<' '<<filter4<<'\n';}
