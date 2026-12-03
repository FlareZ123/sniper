#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
using namespace std;using ll=long long;
bool reg(array<int,5>w,array<int,5>t){int gg[32]={};for(int s=1;s<32;s++){int low=__builtin_ctz((unsigned)s),prev=s&(s-1);gg[s]=gcd(gg[prev],w[low]);if(gg[s]==1||(prev&&gg[s]==gg[prev]))continue;int den=0,num=0;for(int z:w)den+=z%gg[s]==0;for(int z:t)num+=z%gg[s]==0;if(num<den)return false;}return true;}
int mask(int w,array<int,5>t){int m=0;for(int z=1;z<5;z++)if(t[z]%w==0)m|=1<<(z-1);return m;}
bool match3(int m0,int m1,int m2){for(int i=0;i<4;i++)if(m0>>i&1)for(int j=0;j<4;j++)if(j!=i&&(m1>>j&1))if(m2&~((1<<i)|(1<<j)))return true;return false;}
bool rep(int n,int a,int b){if(n<0)return false;int g=gcd(a,b);if(n%g)return false;for(int x=0;x<b/g&&x*a<=n;x++)if((n-x*a)%b==0)return true;return false;}
bool groupN(array<int,3>w,array<int,3>m,array<int,4>t,int g,int a,int b){for(int p=0;p<3;p++)for(int q=p+1;q<3;q++){int r=3-p-q;for(int T=0;T<4;T++)if((m[p]&m[q])>>T&1)for(int U=0;U<4;U++)if(U!=T&&(T==0||U==0)&&rep(t[U],w[p],w[q]))for(int V=0;V<4;V++)if(V!=T&&V!=U&&(m[r]>>V&1)){int W=6-T-U-V;if(U==0)return true;if(W==1||W==2){if(p!=0||rep(t[U],g,w[q]))return true;}if(W==3&&(r==2||g*w[2]<a+b))return true;}}return false;}
// Exact cyclotomic inequalities for two- or three-factor subquotients.
bool smallreg(vector<int>w,vector<int>t){for(int m=1;m<(1<<(int)w.size());m++){int g=0;for(int i=0;i<(int)w.size();i++)if(m>>i&1)g=gcd(g,w[i]);int l=0,r=0;for(int v:w)l+=(v%g==0);for(int v:t)r+=(v%g==0);if(l>r)return false;}return true;}
// Flags: 1 two/three outside complementary subquotients; 2 c-plus-outside subquotient;
// 4 N matched to the third outsider; 8 internal c,d shared target, h|Z, g|Z.
int newmask(int C,int a,int b,int c,int h,int d){int g=gcd(a,b),L=C-c,N=C-h,D=C-a,E=C-b,Z=C-d,m=0;if(smallreg({h,d},{N,Z})&&smallreg({c,h,d},{L,N,Z}))m|=1;if(Z%d==0&&smallreg({c,d},{L,Z})&&(N%h==0||D%h==0||E%h==0))m|=2;if(N%h==0&&smallreg({c,h},{L,N})&&(Z%d==0||D%d==0||E%d==0))m|=2;array<int,3>w={c,h,d},t={D,E,Z};for(int p=0;p<3;p++)for(int q=p+1;q<3;q++){int r=3-p-q;if(N%w[r])continue;for(int T=0;T<3;T++)if(t[T]%w[p]==0&&t[T]%w[q]==0)for(int U=0;U<3;U++)if(U!=T&&rep(t[U],w[p],w[q]))m|=4;}if(Z%h==0&&Z%g==0&&((D%c==0&&D%d==0)||(E%c==0&&E%d==0))&&smallreg({c,d},{D,E}))m|=8;
// Flag 16: common-internal pair splitting theorem, T=C-i and U=C-j.
for(int o=0;o<2;o++){int i=o?b:a,j=o?a:b,T=C-i,U=C-j;
 if(T%c==0&&T%d==0&&(Z%h==0||U%h==0)){
  int s=gcd(c,d);if(C%s==0||rep(U,c,d)||rep(N,c,d))m|=16;
 }
 if(T%c==0&&T%h==0&&(Z%d==0||U%d==0)){
  int s=gcd(c,h);if(C%s==0||rep(U,c,h)||rep(Z,c,h)||(U%d==0&&2*(j+c+d)>C))m|=16;
 }
 if(T%h==0&&T%d==0&&(U%c==0||Z%c==0))m|=16;
}return m;}
int main(int argc,char**argv){int maxC=argc>1?atoi(argv[1]):2000;if(maxC<1||maxC>2000)return 2;vector<vector<int>> divs(maxC+1);for(int d=2;d<=maxC;d++)for(int i=d;i<=maxC;i+=d)divs[i].push_back(d);ll cnt=0,cl=0,ncl=0;array<ll,32> flags{};map<array<int,3>,pair<ll,array<int,6>>> patterns;vector<int> seen(maxC+1);int stamp=0;
for(int g=2;g<=maxC/12;g++)for(int A=3;g*A*A<maxC;A++)for(int B=A+1;g*A*B<maxC;B++)if(gcd(A,B)==1){int a=g*A,b=g*B,L=g*A*B;if(2*(a+b)>=L)continue;for(int c=2;c<=min(maxC-L,L-2*(a+b)-1);c++)if(gcd(c,g)==1){int C=L+c,D=C-a,E=C-b;for(int x=1;2*(x*a+b)+c<L;x++)for(int y=1;2*(x*a+y*b)+c<L;y++){int h=c+x*a+y*b,N=C-h;int cm=(N%c==0?1:0)|(D%c==0?2:0)|(E%c==0?4:0),hm=(N%h==0?1:0)|(D%h==0?2:0)|(E%h==0?4:0);bool cL=L%c==0,hL=L%h==0;++stamp;for(int T:{L,N,D,E,C})for(int d:divs[T]){if(seen[d]==stamp)continue;seen[d]=stamp;if(2*d>=C||gcd(d,g)>1)continue;int Z=C-d,mc=cm|(Z%c==0?8:0),mh=hm|(Z%h==0?8:0);if((!mc&&!cL)||(!mh&&!hL))continue;array<int,5>w={a,b,c,h,d},t={L,N,D,E,Z};int md=mask(d,t);if(!md&&L%d!=0)continue;if(!reg(w,t)||match3(mc,mh,md))continue;int s=gcd(h,d);bool reg2=(N%h==0||Z%h==0)&&(N%d==0||Z%d==0)&&N%s==0&&Z%s==0;bool distinct2=mh&&md&&__builtin_popcount((unsigned)(mh|md))>=2;if(cL&&(distinct2||(md&8)||reg2))continue;else if(cL&&(((mh&md&2)&&(C%s==0||E%s==0))||((mh&md&4)&&(C%s==0||D%s==0))))continue;else if(groupN({c,h,d},{mc,mh,md},{N,D,E,Z},g,a,b))continue;cnt++;if(cL){cl++;continue;}ncl++;int flags0=newmask(C,a,b,c,h,d);flags[flags0]++;if(flags0)continue;auto key=array<int,3>{mc,mh,md};auto &p=patterns[key];p.first++;if(p.second[0]==0||C<p.second[0])p.second={C,a,b,c,h,d};}}}}
cerr<<"prior residual="<<cnt<<" cL (not tested)="<<cl<<" c not L="<<ncl<<" newly covered="<<ncl-flags[0]<<" still residual="<<cl+flags[0]<<" remaining patterns="<<patterns.size()<<"\n";for(int m=0;m<32;m++)if(flags[m])cerr<<"mask="<<m<<" count="<<flags[m]<<"\n";for(auto [k,v]:patterns){cerr<<k[0]<<","<<k[1]<<","<<k[2]<<" count="<<v.first<<" first=";for(int t:v.second)cerr<<t<<",";cerr<<"\n";}}
