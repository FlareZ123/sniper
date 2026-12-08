// Exact projected parking transfer with a common untouched separator.
// Offset 0 is the high end. Sentinels represent invisible or absent cars.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using S=int64_t; using U=uint64_t;
U power(U b,int t){U z=1;for(int i=0;i<t;i++){assert(z<=numeric_limits<U>::max()/b);z*=b;}return z;}
string dec(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back(char('0'+x%10));x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
S narrow(I x){assert(x>=numeric_limits<S>::min()&&x<=numeric_limits<S>::max());return S(x);}
using Q=array<int,16>;
bool decode(U id,int t,int L,Q&q,int&sent){int B=L+1;sent=0;uint64_t bits=0;assert(L<64);for(int j=0;j<t;j++){q[j]=id%B;id/=B;if(q[j]==L)sent++;else{uint64_t b=U(1)<<q[j];if(bits&b)return false;bits|=b;}}return true;}
struct Layer {int t,L,B;U tailN,N;vector<S> a;Layer(int t_,int L_,bool make):t(t_),L(L_),B(L+1),tailN(power(B,t-1)),N(power(B,t)){if(make)a.resize(N);}S get(U i)const{return a.empty()?0:a[i];}S empty()const{return get(N-1);} };
struct Signs{U states=0,bad=0;I min=0;Q witness{};void add(I x,I target,const Q&q){if(!states||x<min){min=x;witness=q;}states++;if(x<target)bad++;}};
struct Config {int t,N,k,d;bool symbolic,upper;int width(int h)const{return symbolic?t+h+1:min(N,t+h+1);} };
I base_score(const Config&C,int R){if(C.upper){if(C.d==0)return C.t-(C.N-C.t)*R;if(C.d==1&&C.symbolic)return -R;}else{if(C.d==0)return (C.N-C.t+1)*R-(C.t-1);if(C.d==1&&C.symbolic)return R;}return 0;}
Layer initial(const Config&C){Layer a(C.t,C.width(0),C.d<=1);if(a.a.empty())return a;Q q;int sent;for(U id=0;id<a.N;id++)if(decode(id,C.t,a.L,q,sent)){int r=0;while(r<a.L&&find(q.begin(),q.begin()+C.t,r)!=q.begin()+C.t)r++;a.a[id]=narrow(base_score(C,r));}return a;}
vector<S> newest(const Layer&a){if(a.a.empty())return {};auto b=a.a.begin()+U(a.L)*a.tailN;return vector<S>(b,b+a.tailN);}
Layer nextLayer(const Config&C,const Layer&a,int h,const vector<S>&prevCoef,bool final,Signs&sign,vector<I>&oldest){
 int t=C.t,K=a.L,L=C.width(h);bool make=!final && C.d<=h+1;Layer b(t,L,make);
 if(C.d>h+1)return b;
 const int B=b.B,D=a.B;Q q{},witness{};int sent;array<bool,64>occ{};array<int,64>vac{};array<S,64>w{};array<int,64>g{};assert(L<64);
 if(final)oldest.resize(b.tailN);
 I target=C.d==0&&!C.upper?1:0;
 for(U id=0;id<b.tailN;id++){
   if(!decode(id,t-1,L,q,sent))continue;
   U tail=0,p=1;for(int j=0;j<t-1;j++){tail+=U(min(K,q[j]))*p;p*=D;if(q[j]<L)occ[q[j]]=true;witness[j+1]=q[j];}assert(p==a.tailN);
   I total=I(a.get(tail+U(K)*p))*(C.N-L);
   if(C.symbolic&&C.d>0&&!prevCoef.empty())total+=prevCoef[tail];
   int nv=0;
   for(int x=0;x<L;x++)if(!occ[x]){vac[nv++]=x;w[x]=a.get(tail+U(min(K,x))*p);}
   for(int j=0;j<nv;j++){int x=vac[j];g[x]=(j+1<nv?vac[j+1]:L)-x;total+=I(w[x])*g[x];}
   U off=id*B;
   if(final){oldest[id]=total;if(C.symbolic||sent+1<=C.N-L){witness[0]=L;sign.add(total,target,witness);}}else b.a[off+L]=narrow(total);
   for(int j=0;j<nv;j++){int x=vac[j];I val=total+I(g[x])*(I(j?w[vac[j-1]]:0)-w[x]);if(final){if(C.symbolic||sent<=C.N-L){witness[0]=x;sign.add(val,target,witness);}}else b.a[off+x]=narrow(val);}
   for(int j=0;j<t-1;j++)if(q[j]<L)occ[q[j]]=false;
 }
 return b;
}
using Poly=array<I,16>;
// j<t initial arrivals: simulate all on the same final band. Since L>k+j
// in symbolic mode, the same common-gap argument proves exact prefix scores.
void extraV(const Config&C,const vector<I>&oldest,int L,int j,int i,const Q&q,const Poly&co,vector<I>&out){
 int t=C.t;
 if(i==j){assert(q[0]==L);U tail=0,p=1;for(int k=1;k<t;k++){tail+=U(q[k])*p;p*=L+1;}I val=oldest[tail];for(int e=0;e<=j;e++){assert(C.d+e<(int)out.size());out[C.d+e]+=co[e]*val;}return;}
 Q tail=q;array<bool,64>occ{};for(int k=0;k<t;k++)if(q[k]<L)occ[q[k]]=true;
 for(int k=0;k+1<t;k++)tail[k]=q[k+1];tail[t-1]=L;
 if(C.symbolic||C.N>L){Poly w{};for(int e=0;e<=i;e++){w[e]+=co[e]*(C.N-L);if(C.symbolic)w[e+1]+=co[e];}extraV(C,oldest,L,j,i+1,tail,w,out);}
 for(int x=0;x<L;){if(occ[x]){x++;continue;}int y=x+1;while(y<L&&occ[y])y++;tail[t-1]=x;Poly w{};for(int e=0;e<=i;e++)w[e]=co[e]*(y-x);extraV(C,oldest,L,j,i+1,tail,w,out);x=y;}
}
void guard(const Config&C){assert(C.t>=1&&C.t<=14&&C.k>=C.t&&C.d>=0&&C.d<=C.k+1);int L=C.width(C.k);if(C.symbolic)assert(C.N>=L);
 I n=C.N+(C.symbolic?1:0),b=(C.t+1)*(n+1),lim64=I(1)<<62,lim128=I(1)<<124;
 for(int i=0;i<C.k-1;i++){assert(b<lim64/n);b*=n;}
 assert(b<lim64);for(int i=C.k-1;i<C.k+C.t-1;i++){assert(b<lim128/n);b*=n;}
}
int run(const Config&c0,bool all){Config C=c0;guard(C);vector<vector<S>>prev(C.k),cur(C.k);vector<vector<I>>prefix(C.k+C.t);for(int m=C.t;m<C.k+C.t;m++)prefix[m].resize(m+2);bool fail=false;int dmax=all&&C.symbolic?C.k+1:C.d;
 for(int d=C.d;d<=dmax;d++){
  C.d=d;auto a=initial(C);cur[0]=newest(a);Signs sg;vector<I>oldest;
  for(int h=1;h<=C.k;h++){
   a=nextLayer(C,a,h,prev[h-1],h==C.k,sg,oldest);
   if(h<C.k){cur[h]=newest(a);if(h>=C.t && d<=h+1)prefix[h][d]=a.empty();}
  }
  cout<<"score "<<(C.upper?"upper":"lower")<<" t="<<C.t<<" d="<<d<<" n="<<C.N<<" k="<<C.k<<" states="<<sg.states<<" bad="<<sg.bad<<" min="<<dec(sg.min)<<" witness=";for(int j=0;j<C.t;j++)cout<<sg.witness[j]<<",";cout<<endl;
  if(sg.bad){fail=true;break;}
  for(int j=0;j<C.t;j++){Q q;fill(q.begin(),q.end(),C.width(C.k));Poly p{};p[0]=1;extraV(C,oldest,C.width(C.k),j,0,q,p,prefix[C.k+j]);}
  prev.swap(cur);for(auto&v:cur){vector<S>().swap(v);}
 }
 if(!fail&&(all||!C.symbolic))for(int m=C.t;m<C.k+C.t;m++){
  int end=C.symbolic?m+1:0;for(int d=0;d<=end;d++){I target=d==0&&!C.upper?1:0;if(prefix[m][d]<target){fail=true;cout<<"prefix FAIL m="<<m<<" d="<<d<<" value="<<dec(prefix[m][d])<<endl;}}
 }
 cout<<"FINAL t="<<C.t<<" n="<<C.N<<" k="<<C.k<<" symbolic="<<C.symbolic<<" score="<<(C.upper?"upper":"lower")<<" "<<(fail?"FAIL":"PASS")<<endl;return fail;
}
int main(int argc,char**argv){assert(argc==7);Config C{};C.symbolic=string(argv[1])=="symbolic";C.t=stoi(argv[2]);C.N=stoi(argv[3]);C.k=stoi(argv[4]);C.upper=stoi(argv[5]);C.d=0;bool all=stoi(argv[6]);return run(C,all);}
