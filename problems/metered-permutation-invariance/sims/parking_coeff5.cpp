// Exact ordinary-coefficient horizon checker, one scalar score at a time.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using S=int64_t;
int ipow(int b,int t){int z=1;for(int i=0;i<t;i++){assert(z<=INT32_MAX/b);z*=b;}return z;}
string dec(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back(char('0'+x%10));x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
S narrow(I x){assert(x>=numeric_limits<S>::min()&&x<=numeric_limits<S>::max());return S(x);}
using Q=array<int,8>;
bool decode(int id,int t,int L,Q&q,int&sent){int B=L+1;sent=0;for(int j=0;j<t;j++){q[j]=id%B;id/=B;if(q[j]==L)sent++;else for(int k=0;k<j;k++)if(q[k]==q[j])return false;}return true;}
struct Layer {int t,L,B,tailN,N;vector<S> a;Layer(int t_,int L_,bool make):t(t_),L(L_),B(L+1),tailN(ipow(B,t-1)),N(ipow(B,t)){if(make)a.resize(N);}S get(int i)const{return a.empty()?0:a[i];}S empty()const{return get(N-1);} };
struct Signs{uint64_t states=0,bad=0;I min=0;void add(I x,I target){if(!states||x<min)min=x;states++;if(x<target)bad++;}};
struct Config {int t,N,k,d;bool symbolic,upper;int width(int h)const{return symbolic?(h+1)*t:std::min(N,(h+1)*t);} };
I base_score(const Config&C,int R){if(C.upper){if(C.d==0)return C.t-(C.N-C.t)*R;if(C.d==1&&C.symbolic)return -R;}else{if(C.d==0)return (C.N-C.t+1)*R-(C.t-1);if(C.d==1&&C.symbolic)return R;}return 0;}
Layer initial(const Config&C){Layer a(C.t,C.width(0),C.d<=1);if(a.a.empty())return a;Q q;int sent;for(int id=0;id<a.N;id++)if(decode(id,C.t,a.L,q,sent)){int r=0;while(r<a.L&&find(q.begin(),q.begin()+C.t,r)!=q.begin()+C.t)r++;a.a[id]=narrow(base_score(C,r));}return a;}
vector<S> newest(const Layer&a){if(a.a.empty())return {};auto b=a.a.begin()+size_t(a.L)*a.tailN;return vector<S>(b,b+a.tailN);}
// All coefficients below d-1 are only used through the newest-invisible slice.
// This reduces memory from a polynomial at every state to two scalar layers.
Layer nextLayer(const Config&C,const Layer&a,int h,const vector<S>&prevCoef, bool final,Signs&sign,vector<I>&oldest){
 int t=C.t,K=a.L,L=C.width(h);bool make=!final && C.d<=h+1;Layer b(t,L,make);
 if(C.d>h+1)return b;
 const int B=b.B,D=a.B;Q q;int sent;array<bool,256>occ{};array<int,256>vac{};array<S,256>w{};array<int,256>g{};assert(L<256);
 if(final)oldest.resize(b.tailN);
 I target=C.d==0&&!C.upper?1:0;
 for(int id=0;id<b.tailN;id++){
   if(!decode(id,t-1,L,q,sent))continue;
   int tail=0,p=1;for(int j=0;j<t-1;j++){tail+=min(K,q[j])*p;p*=D;if(q[j]<L)occ[q[j]]=true;}assert(p==a.tailN);
   I total=I(a.get(tail+K*p))*(C.N-L);
   if(C.symbolic&&C.d>0&&!prevCoef.empty())total+=prevCoef[tail];
   int nv=0;
   for(int x=0;x<L;x++)if(!occ[x]){vac[nv++]=x;w[x]=a.get(tail+min(K,x)*p);}
   for(int j=0;j<nv;j++){int x=vac[j];g[x]=(j+1<nv?vac[j+1]:L)-x;total+=I(w[x])*g[x];}
   int off=id*B;
   if(final){oldest[id]=total;if(C.symbolic||sent+1<=C.N-L)sign.add(total,target);}else b.a[off+L]=narrow(total);
   for(int j=0;j<nv;j++){int x=vac[j];I val=total+I(g[x])*(I(j?w[vac[j-1]]:0)-w[x]);if(final){if(C.symbolic||sent<=C.N-L)sign.add(val,target);}else b.a[off+x]=narrow(val);}
   for(int j=0;j<t-1;j++)if(q[j]<L)occ[q[j]]=false;
 }
 return b;
}
// For j<t extra initial arrivals, no actual newcomer can depart. If i
// have arrived, displacement <=i, so the predecessor band is only i
// wider than the next one (as opposed to the full-state width t).
int padWidth(const Config&C,int L,int j,int i){int z=L+(j*(j-1)-i*(i-1))/2;return C.symbolic?z:min(C.N,z);}
using Poly=array<I,10>;
// Prefix output has maximum degree t+k; t=5,k=9 so use a separate vector.
void extraV(const Config&C,const vector<I>&oldest,int L,int j,int i,const Q&q,const Poly&co,vector<I>&out){
 int t=C.t;
 if(i==j){assert(q[0]==L);int tail=0,p=1;for(int k=1;k<t;k++){tail+=q[k]*p;p*=L+1;}I val=oldest[tail];for(int e=0;e<=j;e++){assert(C.d+e<(int)out.size());out[C.d+e]+=co[e]*val;}return;}
 int U=padWidth(C,L,j,i),K=padWidth(C,L,j,i+1);Q tail=q;array<bool,256>occ{};for(int k=0;k<t;k++)if(q[k]<U)occ[q[k]]=true;
 for(int k=0;k+1<t;k++)tail[k]=min(K,q[k+1]);tail[t-1]=K;
 if(C.symbolic||C.N>U){Poly w{};for(int e=0;e<=i;e++){w[e]+=co[e]*(C.N-U);if(C.symbolic)w[e+1]+=co[e];}extraV(C,oldest,L,j,i+1,tail,w,out);}
 for(int x=0;x<U;){if(occ[x]){x++;continue;}int y=x+1;while(y<U&&occ[y])y++;tail[t-1]=min(K,x);Poly w{};for(int e=0;e<=i;e++)w[e]=co[e]*(y-x);extraV(C,oldest,L,j,i+1,tail,w,out);x=y;}
}
void guard(const Config&C){assert(C.t>=1&&C.t<=7&&C.k>=C.t&&C.d>=0&&C.d<=C.k+1);int L=C.width(C.k);if(C.symbolic)assert(C.N>=padWidth(C,L,C.t-1,0));
 // Absolute coefficients are bounded by evaluating the positive majorant
 // at z=1, since all transfer polynomial coefficients are nonnegative.
 // At a fixed n, each absolute score is <= (t+1)*(n+1)*n^h.
 // Thus bound scalar storage through k-1 and signed-128 accumulations
 // through the longest prefix; intermediate redistribution <4 times bound.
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
   cout<<"coef "<<d<<" horizon "<<h<<" complete"<<endl;
  }
  cout<<"score "<<(C.upper?"upper":"lower")<<" d="<<d<<" n="<<C.N<<" k="<<C.k<<" states="<<sg.states<<" bad="<<sg.bad<<" min="<<dec(sg.min)<<endl;
  if(sg.bad){fail=true;break;}
  for(int j=0;j<C.t;j++){Q q;fill(q.begin(),q.end(),padWidth(C,C.width(C.k),j,0));Poly p{};p[0]=1;extraV(C,oldest,C.width(C.k),j,0,q,p,prefix[C.k+j]);}
  prev.swap(cur);for(auto&v:cur){vector<S>().swap(v);} // free older slice
 }
 if(!fail&&(all||!C.symbolic))for(int m=C.t;m<C.k+C.t;m++){
  int end=C.symbolic?m+1:0;for(int d=0;d<=end;d++){I target=d==0&&!C.upper?1:0;if(prefix[m][d]<target){fail=true;cout<<"prefix FAIL m="<<m<<" d="<<d<<" value="<<dec(prefix[m][d])<<endl;}}
 }
 cout<<"FINAL t="<<C.t<<" n="<<C.N<<" k="<<C.k<<" symbolic="<<C.symbolic<<" score="<<(C.upper?"upper":"lower")<<" "<<(fail?"FAIL":"PASS")<<endl;return fail;
}
int main(int argc,char**argv){assert(argc==7);Config C{};C.symbolic=string(argv[1])=="symbolic";C.t=stoi(argv[2]);C.N=stoi(argv[3]);C.k=stoi(argv[4]);C.upper=stoi(argv[5]);C.d=0;bool all=stoi(argv[6]);return run(C,all);}
