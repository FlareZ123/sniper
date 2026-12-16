// Independent bipartite, color-budget certificate. Requires A32 directional definitions.
#define main directional_main
#include "geodesic-directional-agent32.cpp"
#undef main
#include <map>
#include <tuple>
#include <functional>
#include <fstream>
#include <sstream>
#include <array>
using Mat=vector<vector<Z>>;
Mat square(int n,Z init=0){return Mat(n+1,vector<Z>(n+1,init));}
struct Profile {Z A,H;W w;bool multi;};
struct Side {Z A=0,J=0;vector<Profile> full;};
struct ColorBound{
 int N; Mat F,G,P,M;vector<vector<vector<Side>>> s;vector<Z> U;vector<Z> small={0,1,3,6,12,20,33,49,74,105,151,209,303,421,605};
 ColorBound(int n,const string&fn):N(n),F(square(n)),G(square(n)),P(square(n)),M(square(n)),s(n+1,vector<vector<Side>>(n+1)),U(n+1){assert(n<=56);F[0][0]=1;for(int z=0;z<=n;z++)for(int x=0;x<=z;x++){int y=z-x;for(int a=1;a<=x;a++)if(F[y][x-a])F[x][y]=max(F[x][y],1+a*F[y][x-a]);G[x][y]=F[x][y];if(x)G[x][y]=max(G[x][y],G[x-1][y]);if(y)G[x][y]=max(G[x][y],G[x][y-1]);for(int i=0;i<=x;i++)for(int j=0;j<=y;j++)P[x][y]=max(P[x][y],G[i][j]*G[x-i][y-j]);}
  for(int z=1;z<=n;z++)for(int x=1;x<=z;x++){int y=z-x;s[x][y].resize(x+1);for(int a=1;a<=x;a++){
   Side &t=s[x][y][a];if(y==0){if(a==x){t.A=a;t.full.push_back({a,a,{a},false});}continue;}vector<Profile> tmp;
   for(int b=1;b<=y;b++){const Side&v=s[y][x-a][b];if(!v.A)continue;t.A=max(t.A,a*(1+v.A));if(a>=2){assert(v.A%b==0);t.J=max(t.J,a+(a*b-1)*(v.A/b));}if(v.J)t.J=max(t.J,a*(1+v.J));for(auto p:v.full){p.A=a*(1+p.A);p.H+=p.A+b*c2(a)+a*c2(b);p.w.insert(p.w.begin(),a);tmp.push_back(move(p));}}
   sort(tmp.begin(),tmp.end(),[](const Profile&a,const Profile&b){if(a.A!=b.A)return a.A>b.A;return a.H>b.H;});Z maxH=-1;for(int i=0;i<(int)tmp.size();){int j=i+1;while(j<(int)tmp.size()&&tmp[j].A==tmp[i].A&&tmp[j].H==tmp[i].H)j++;if(tmp[i].H>maxH){tmp[i].multi|=(j-i>1);maxH=tmp[i].H;t.full.push_back(move(tmp[i]));}i=j;}
   assert(t.A==a*F[y][x-a]);
  }}
  for(int i=0;i<=min(n,14);i++)U[i]=small[i];ifstream in(fn);string line;while(getline(in,line)){istringstream ss(line);int k;ss>>k;size_t pos=line.find(" U=");if(pos==string::npos)continue;string val=line.substr(pos+3);Z v=0;for(char c:val){if(c<'0'||c>'9')break;v=v*10+(c-'0');}if(k<=n&&k>=15)U[k]=v;}
  for(int i=0;i<=n;i++)assert(U[i]||i==0);
 }
 Z del(int p,int q){assert(p>=1);Z cap=1;for(int a=1;a<=q;a++)cap=max(cap,1+a*G[p-1][q-a]+c2(a)*P[p-1][q-a]);return cap;}
 Z exc(int x,int y,int a){return c2(a)*P[y][x-a];}
 Z side(int x,int y,int a,int b,Z alpha){Z e=exc(x,y,a),v=M[x][y]+b*e;for(int r=1;r<=b;r++)v=min(v,M[x][y+r]-r*(1+alpha)-a*c2(r)+(b-r)*e);return v;}
 Z good(int x,int y,int a,int b){return side(x,y,a,b,x+y);}
 Z bestlayer(int x,int y){Z v=x+y;for(int a=1;a<=x;a++)for(auto&p:s[x][y][a].full)v=max(v,p.H);for(int a=1;a<=y;a++)for(auto&p:s[y][x][a].full)v=max(v,p.H);return v;}
};
struct PairCap{int u,w,c;};
struct Sig{int S,h,flags;vector<PairCap> cnt;};
struct Prof{int S,h,flags;Z I;};
using SigTable=vector<vector<vector<Sig>>>;
SigTable signatures(){SigTable X(9,vector<vector<Sig>>(13));for(int a=1;a<=8;a++)for(int b=1;b<=12;b++){
 bool ex=(a<=3&&b<=10)||(a==4&&b<=6)||(a==5&&b<=4)||(a==6&&b<=3)||(a<=8&&b<=2);if(!ex)continue;
 vector<int> masks;function<void(int,int,int,int,bool)> go=[&](int left,int start,int S,int h,bool cf){if(!left){Sig t{S,h,0,{}};bool rf=false;for(int x=0;x<a;x++)for(int y=x+1;y<a;y++){int u=0,w=0,c=0;for(int z:masks){bool xx=z>>x&1,yy=z>>y&1;if(xx&&yy)c++;else if(xx)u++;else if(yy)w++;}if(!c)rf=true;t.cnt.push_back({min(u,w),max(u,w),c});}t.flags=(rf?1:0)|(cf?2:0);X[a][b].push_back(move(t));return;}for(int z=start;z<(1<<a);z++){bool now=cf;for(int old:masks)if(!(old&z)){now=true;break;}masks.push_back(z);int k=__builtin_popcount((unsigned)z);go(left-1,z,S+k,min(h,k),now);masks.pop_back();}};go(b,1,0,a,false);
 }return X;}
vector<Z> conv(const vector<Z>&v,int q){int m=v.size()-1;vector<Z>dp(1,0);for(int i=0;i<q;i++){vector<Z>next(dp.size()+m,-1);for(int j=0;j<(int)dp.size();j++)if(dp[j]>=0)for(int k=0;k<=m;k++)if(v[k]>=0)next[j+k]=max(next[j+k],dp[j]+v[k]);dp.swap(next);}return dp;}
struct Local{
 int p,q;ColorBound&B;vector<vector<vector<Prof>>> exact;vector<vector<vector<Z>>> wide;
 Local(int p,int q,ColorBound&B,const SigTable&S):p(p),q(q),B(B),exact(q+1,vector<vector<Prof>>(p)),wide(q+1,vector<vector<Z>>(p)){
  for(int a=1;a<=min(q,8);a++)for(int b=1;b<=min(p-1,12);b++){
   int k=a*(a-1)/2;vector<vector<Z>> ep(b+1,vector<Z>(b+1));for(int u=0;u<=b;u++)for(int w=u;u+w<=b;w++)for(int i=0;i<=q-a;i++)for(int j=0;j<=p-1-b;j++)ep[u][w]=max(ep[u][w],(1+u*B.G[i][j])*(1+w*B.G[q-a-i][p-1-b-j]));
   if(!S[a][b].empty()){map<tuple<int,int,int>,Z> tab;for(const Sig&t:S[a][b]){Z I=0;for(auto v:t.cnt)I+=min(ep[v.u][v.w],B.P[p-1-v.c][q-a]);auto key=make_tuple(t.S,t.h,t.flags);tab[key]=max(tab[key],I);}for(auto&[key,I]:tab){auto [s,h,f]=key;exact[a][b].push_back({s,h,f,I});}}
   else{vector<Z>C(b+1),E(b+1),H(2*b+1,-1);for(int c=0;c<=b;c++)C[c]=B.P[p-1-c][q-a];for(int e=0;e<=b;e++){for(int u=0;u<=e/2;u++)E[e]=max(E[e],ep[u][e-u]);for(int c=0;c+e<=b;c++)H[e+2*c]=max(H[e+2*c],min(E[e],C[c]));}auto cc=conv(C,k),ee=conv(E,k),hh=conv(H,k);for(int i=1;i<(int)ee.size();i++)ee[i]=max(ee[i],ee[i-1]);wide[a][b].resize(a*b+1);for(int s=b;s<=a*b;s++){int d=s/b,r=s%b,cm=b*d*(d-1)/2+r*d,em=b*d*(a-d)+r*(a-2*d-1),hm=(a-1)*s;assert(hh[hm]>=0);wide[a][b][s]=min({cc[cm],ee[em],hh[hm]});}}
  }
 }
};
struct Cut{bool feasible=false;Z all=-1,noncan=-1,gx=0,gy=0;};
using State=vector<vector<array<vector<Forms>,2>>>;
using Cuts=vector<vector<array<vector<vector<Cut>>,2>>>;
struct TrialC{
 ColorBound&B;int p,q,n;array<int,2> size;Z Kcan;W can,rev;bool canSplit;Cuts cuts;const SigTable&S;vector<Local> loc;
 TrialC(ColorBound&B,int p,int q,const SigTable&S):B(B),p(p),q(q),n(p+q),size{p,q},Kcan(n>=11?score(canonical(n)):0),can(n>=11?canonical(n):W{}),rev(can),canSplit(false),cuts(p+1,vector<array<vector<vector<Cut>>,2>>(q+1)),S(S){reverse(rev.begin(),rev.end());int cp=0;for(int i=0;i<(int)can.size();i+=2)cp+=can[i];canSplit=(cp==p||cp==q);
  for(int x=0;x<=p;x++)for(int y=0;y<=q;y++)for(int c=0;c<2;c++){
   int s0=c?y:x,s1=c?x:y,t0=size[1-c]-s1,t1=size[c]-s0;
   auto& m=cuts[x][y][c];m.resize(s0+1);for(int a=1;a<=s0;a++){m[a].resize(t0+1);for(int b=1;b<=t0;b++){
    const Side&A=B.s[s0][s1][a],&Y=B.s[t0][t1][b];if(!A.A||!Y.A)continue;Cut&v=m[a][b];v.feasible=true;v.gx=B.good(s0,s1,a,b);v.gy=B.good(t0,t1,b,a);
    auto upd=[&](Z z,bool canon=false){v.all=max(v.all,z);if(!canon)v.noncan=max(v.noncan,z);};
    if(A.J&&Y.J)upd(A.J*Y.J+B.side(s0,s1,a,b,A.J)+B.side(t0,t1,b,a,Y.J));
    if(A.J){Z xcap=B.side(s0,s1,a,b,A.J);for(auto&z:Y.full)upd(A.J*z.A+xcap+z.H+a*c2(b));}
    if(Y.J){Z ycap=B.side(t0,t1,b,a,Y.J);for(auto&z:A.full)upd(Y.J*z.A+ycap+z.H+b*c2(a));}
    for(auto&u:A.full)for(auto&z:Y.full){Z val=u.A*z.A+u.H+z.H+b*c2(a)+a*c2(b);bool canon=false;if(!u.multi&&!z.multi&&val==Kcan){W w=u.w;reverse(w.begin(),w.end());w.insert(w.end(),z.w.begin(),z.w.end());canon=(w==can||w==rev);}upd(val,canon);}
   }}
  }
 }
 Z eval(const Forms&fs,Z S,Z T){Z r=-1;for(auto z:fs)r=max(r,z.c*S+z.d*T);return r;}
 array<Z,2> calc(Z K,bool canon,array<Z,2>D,bool local){
  State dp(p+1,vector<array<vector<Forms>,2>>(q+1));
  auto flag=[&](int x,int y,int c,int a,int b){auto&v=cuts[x][y][c][a][b];bool row=false,col=false;if(D[0]>=0){row=(p-x)*D[0]+(q-y)*D[1]-c2(n-x-y)+v.gx<K;col=x*D[0]+y*D[1]-c2(x+y)+v.gy<K;}return (row?1:0)|(col?2:0);};
  for(int x=p;x>=0;x--)for(int y=q;y>=0;y--)for(int c=0;c<2;c++){
   int s0=c?y:x,s1=c?x:y,t0=size[1-c]-s1;auto& m=dp[x][y][c];m.resize(s0+1);for(int a=1;a<=s0;a++){
    if(x==p&&y==q){m[a]={{1,0}};continue;}Forms v;Z best=0;
    for(int b=1;b<=t0;b++){const Cut&ct=cuts[x][y][c][a][b];if(!ct.feasible)continue;int f=flag(x,y,c,a,b);bool row=f&1,col=f&2,inc=(canon?ct.noncan:ct.all)<K;if(a==1&&(f||inc))continue;if(b==1&&col)continue;const auto& dest=dp[x+(c?b:0)][y+(c?0:b)][1-c][b];for(auto z:dest){Z C=z.c,E=z.d;if(row&&col)v.push_back({1+C,(b-2)*C+(b-1)*E});else if(row)v.push_back({1,b*C+(b-1)*E});else if(col)v.push_back({1+(b-1)*C+(b-2)*E,E});else if(inc)v.push_back({1+(b-1)*(C+E),C});else best=max(best,1+b*C+(b-1)*E);}}
    if(best)v.push_back({best,0});sort(v.begin(),v.end(),[](Form a,Form b){return a.c!=b.c?a.c>b.c:a.d>b.d;});Z mx=-1;for(auto z:v)if(z.c+z.d>mx){m[a].push_back(z);mx=z.c+z.d;}
   }
  }
  array<Z,2>res={max(Z(0),eval(dp[1][0][0][1],1,0)),max(Z(0),eval(dp[0][1][1][1],1,0))};if(!local)return res;
  if(loc.empty()){loc.emplace_back(p,q,B,S);loc.emplace_back(q,p,B,S);}
  for(int c=0;c<2;c++){
   const Local&L=loc[c];int own=size[c],opp=size[1-c];Z root=0,threshold=K-B.M[own-1][opp];for(int a=1;a<=opp;a++){
    int x=c?a:1,y=c?1:a;Z v=eval(dp[x][y][1-c][a],a,a-1);if(v<0)continue;Z cap=1+v,genI=c2(a)*B.P[own-1][opp-a];if(cap+genI<threshold)continue;if(own==1&&a==opp){root=max(root,cap);continue;}
    for(int b=1;b<own;b++){const auto&fs=dp[x+(c?0:b)][y+(c?b:0)][c][b];if(fs.empty())continue;const Cut&ct=cuts[x][y][1-c][a][b];if(!ct.feasible)continue;int f=flag(x,y,1-c,a,b);bool row=f&1,col=f&2,inc=(canon?ct.noncan:ct.all)<K;if(a==1&&(f||inc))continue;if(b==1&&col)continue;
     int hi=a*b;if(inc)hi=min(hi,a*b-1);if(row)hi=min(hi,b*(a-1));if(col)hi=min(hi,(b-1)*a);if(row&&col)hi=min(hi,a+(b-2)*(a-1));
     auto test=[&](int S,int h,Z I){Z q=min(cap,1+a+eval(fs,S,S-h));if(q+min(genI,I)>=threshold)root=max(root,q);};
     if(!L.exact[a][b].empty()){for(auto&z:L.exact[a][b])if((z.flags&f)==f&&z.S<=hi)test(z.S,z.h,z.I);}
     else if(!L.wide[a][b].empty()){for(int s=b;s<=hi;s++){int h=max(1,s-(b-1)*(row?a-1:a));if(col&&2*h>a)continue;test(s,h,L.wide[a][b][s]);}}
     else if(hi>=b){int h=max(1,hi-(b-1)*(row?a-1:a));if(col&&2*h>a)h=1;test(hi,h,genI);}
    }
   }res[c]=min(res[c],root);
  }
  return res;
 }
 bool prove(Z K,bool canon,bool local,bool log=false){array<Z,2>D={-1,-1};while(true){auto d=calc(K,canon,D,local);if(D[0]>=0){d[0]=min(d[0],D[0]);d[1]=min(d[1],D[1]);}if(log)cout<<" ("<<dec(d[0])<<","<<dec(d[1])<<")";if(p*d[0]+q*d[1]<2*K-n)return true;if(d==D)return false;D=d;}}
};
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):47;string seed=argc>2?argv[2]:"local56.out";int localStart=argc>3?atoi(argv[3]):15;ColorBound B(N,seed);auto sig=signatures();int start=1;if(argc>4){start=atoi(argv[4]);ifstream prev(argv[5]);string line;while(getline(prev,line)){if(line.rfind("ORDER",0)==0)continue;istringstream ss(line);int n,p,q;char comma;string a,b,c;ss>>n>>p>>comma>>q>>a>>b>>c;if(n>=start)continue;assert(comma==','&&a.rfind("U=",0)==0);Z u=0;for(char x:a.substr(2))u=u*10+x-'0';B.M[p][q]=B.M[q][p]=u;}for(int n=1;n<start;n++){B.M[0][n]=B.M[n][0]=n;for(int p=1;p<=n/2;p++)assert(B.M[p][n-p]>0);}}for(int n=start;n<=N;n++){
 B.M[0][n]=B.M[n][0]=n;Z K=n<=14?B.small[n]:score(canonical(n));bool all=true;
 for(int p=1;p<=n/2;p++){int q=n-p;Z U=min({B.U[n],B.M[p-1][q]+B.del(p,q),B.M[p][q-1]+B.del(q,p)});B.M[p][q]=B.M[q][p]=U;Z low=B.bestlayer(p,q);assert(low<=U);TrialC T(B,p,q,sig);bool ok=U<K;if(n>=11&&U>=K){ok=T.prove(K,true,false);if(!ok&&n>=localStart)ok=T.prove(K,true,true);if(ok)U=T.canSplit?K:K-1;}
  if(!ok||!T.canSplit){Z lo=low,hi=U+1;while(hi-lo>1){Z m=(hi+lo)/2;bool pass=T.prove(m,false,false);if(!pass&&n>=localStart)pass=T.prove(m,false,true);if(pass)hi=m;else lo=m;}U=min(U,hi-1);if(U<K)ok=true;}
  assert(low<=U);B.M[p][q]=B.M[q][p]=U;if(n>=11&&!ok)all=false;cout<<n<<" "<<p<<","<<q<<" U="<<dec(U)<<" K="<<dec(K)<<" "<<(ok?"PASS":"OPEN")<<endl;
 }cout<<"ORDER "<<n<<" "<<(all?"PASS":"OPEN")<<endl;
}}
