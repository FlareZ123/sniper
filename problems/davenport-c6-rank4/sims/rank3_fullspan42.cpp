// Agent42: independent full-span rank-three exclusion, F_5.
// Standalone: g++ -std=c++17 -O3 -Wall -Wextra -Werror rank3_fullspan42.cpp -o rank3 && ./rank3
// g: removed singleton type; t: fourth coordinate lifts, modulo shears/scaling.
// Uses exact GF(5), direct cubic monomial multiplication and an affine inverse-scalar solve.
#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <string>
using namespace std;
using V=array<int,4>; using R=array<int,20>; using M=array<int,10>;
const int inv[5]={0,1,3,2,4};
int mod(int x){ x%=5;return x<0?x+5:x; }
int mi[4][4][4], ij[10][2];
int ycodes[12]={17,17,23,23,55,55,80,80,68,68,93,93};
V ys[12]; R T{};
using Triple=array<int,3>; using Class=vector<Triple>;
vector<Class> cls[12];
vector<V> dirs;
struct Basis {
 array<R,20> r{}; int rank=0;
 bool add(R x){
  for(int j=0;j<20;j++)if(x[j]){
   if(r[j][j]){int k=x[j];for(int c=j;c<20;c++)x[c]=mod(x[c]-k*r[j][c]);}
   else{int k=inv[x[j]];for(int c=j;c<20;c++)x[c]=x[c]*k%5;r[j]=x;rank++;return true;}
  } return false;
 }
 vector<R> kernel()const{
  vector<R> b; for(int j=0;j<20;j++)if(!r[j][j]){
   R x{};x[j]=1;for(int i=19;i>=0;i--)if(r[i][i]){int s=0;for(int k=i+1;k<20;k++)s+=r[i][k]*x[k];x[i]=mod(-s);}b.push_back(x);
  }return b;
 }
};
int dot(const R&a,const R&b){int s=0;for(int i=0;i<20;i++)s+=a[i]*b[i];return s%5;}
M contract(const R&b,const V&v){M m{};for(int i=0;i<10;i++){int s=0;for(int j=0;j<4;j++)s+=v[j]*b[mi[j][ij[i][0]][ij[i][1]]];m[i]=s%5;}return m;}
// Put projected monomials first, then R^1, R^2, R^3 to distinguish pure vs mixed.
void init(){
 int n=0;for(int r=0;r<=3;r++)for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++)if((i==3)+(j==3)+(k==3)==r){array<int,3>a={i,j,k};do{mi[a[0]][a[1]][a[2]]=n;}while(next_permutation(a.begin(),a.end()));n++;}
 assert(n==20);n=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++){ij[n][0]=i;ij[n++][1]=j;}
 T[mi[0][0][0]]=1;T[mi[0][0][1]]=4;T[mi[0][2][2]]=1;T[mi[1][1][1]]=1;
 for(int g=0;g<12;g++){int a=ycodes[g];for(int i=0;i<3;i++){ys[g][i]=a%5;a/=5;}}
 int words[16]={};for(int w=0;w<16;w++)for(int g=0;g<12;g++)if(__builtin_parity(w&(4+g)))words[w]|=1<<g;
 map<int,Class> C;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){
  int x=(1<<i)|(1<<j)|(1<<k),key=x;for(int w:words)key=min(key,x^w);C[key].push_back({i,j,k});
 }
 assert(C.size()==116);for(auto&[key,c]:C)for(int g=0;g<12;g++){
  bool good=true;for(auto t:c)for(int v:t)good&=(g!=v);if(good)cls[g].push_back(c);
 }
 for(int g=0;g<12;g++)assert(cls[g].size()==61);
 for(int c=1;c<625;c++){V v{};int x=c;for(int j=0;j<4;j++){v[j]=x%5;x/=5;}int j=0;while(!v[j])j++;if(v[j]==1)dirs.push_back(v);}
 assert(dirs.size()==156);
}
R poly(const Class&K,const V*y){R r{};for(auto t:K)for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)r[mi[a][b][c]]+=y[t[0]][a]*y[t[1]][b]*y[t[2]][c];for(int&i:r)i%=5;return r;}
int det(const V&a,const V&b,const V&c){return mod(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));}
// Row-reduce contraction columns instead of solving a system for each nonzero scale.
// Linear system C_d b + z*(-T(y_g)) = -3 T(d), with z=s^{-1}.
// Return mask of all possible inverse scalars z in {1,2,3,4}.
int possible(const vector<R>&B,const V&d,const V&yg){
 array<M,10> row{};
 auto reduce=[&](M a,bool insert){for(int j=0;j<10;j++)if(a[j]){if(row[j][j]){int k=a[j];for(int c=j;c<10;c++)a[c]=mod(a[c]-k*row[j][c]);}else if(insert){int k=inv[a[j]];for(int c=j;c<10;c++)a[c]=a[c]*k%5;row[j]=a;return M{};}}return a;};
 for(auto&b:B)reduce(contract(b,d),true);
 M u=reduce(contract(T,yg),false),v=reduce(contract(T,d),false);
 int ok=0;for(int z=1;z<5;z++){bool eq=true;for(int i=0;i<10;i++)eq&=(mod(z*u[i]-3*v[i])==0);if(eq)ok|=1<<z;}return ok;
}
int code(const V&v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
bool rigid(int z,const V&d,int g){int s=inv[z];for(int i=0;i<3;i++)if(mod(s*d[i]-2*ys[g][i]))return false;return true;}

using Q=array<int,47>; // 46 unknowns, plus RHS
int qmi[4][4][4][4];
vector<int> masks;
vector<array<int,4>> qm;
int fact[5]={1,1,2,1,4}; // n! modulo 5
struct QB {
 array<Q,46> r{}; int rank=0;
 bool add(Q x){for(int j=0;j<46;j++)if(x[j]){
  if(r[j][j]){int k=x[j];for(int c=j;c<=46;c++)x[c]=mod(x[c]-k*r[j][c]);}
  else{int k=inv[x[j]];for(int c=j;c<=46;c++)x[c]=x[c]*k%5;r[j]=x;rank++;return true;}
 }return !x[46];}
};
void qinit(){init();for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++)for(int l=k;l<4;l++){
 array<int,4>a={i,j,k,l};int n=qm.size();qm.push_back(a);do{qmi[a[0]][a[1]][a[2]][a[3]]=n;}while(next_permutation(a.begin(),a.end()));}
 assert(qm.size()==35);
 for(int E=0;E<4096;E++){int b=0;for(int g=0;g<12;g++)if(E>>g&1)b^=g+4;if(!b)masks.push_back(E);}assert(masks.size()==256);
}
Q eval(const V&v,int rhs){Q r{};for(int k=0;k<35;k++){
 auto m=qm[k]; int a=1;int mul[4]={};for(int i:m){a=a*v[i]%5;mul[i]++;}for(int n:mul)a=a*inv[fact[n]]%5;r[k]=a;
 }for(int i=0;i<10;i++)r[35+i]=v[ij[i][0]]*v[ij[i][1]]%5;r[45]=1;r[46]=rhs;return r;
}
// Quartic contraction C(a)=T, C(y_g,W)=3.
QB base_system(const V*y,int g,const V&a,bool&ok){QB b;ok=true;
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){
  Q r{};for(int l=0;l<4;l++)r[qmi[i][j][k][l]]=a[l];r[46]=T[mi[i][j][k]];if(!b.add(r)){ok=false;return b;}
 }
 for(auto&K:cls[g]){
  Q r{};for(auto t:K)for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)for(int l=0;l<4;l++)r[qmi[i][j][k][l]]+=y[t[0]][i]*y[t[1]][j]*y[t[2]][k]*y[g][l];for(int&i:r)i%=5;r[46]=3;if(!b.add(r)){ok=false;return b;}
 }
 return b;
}
bool pass(const V*y,int g,const V&a){
 bool ok;QB b=base_system(y,g,a,ok);if(!ok)return false;
 V mid{};for(int i=0;i<4;i++){int s=a[i];for(int j=0;j<12;j++)s+=y[j][i];mid[i]=mod(3*s);} // 1/2 =3
 for(int E:masks){V v=mid;for(int j=0;j<12;j++)if(E>>j&1)for(int i=0;i<4;i++)v[i]-=y[j][i];for(int&i:v)i=mod(i);if(!b.add(eval(v,E==0)))return false;}
 // The linear difference q(t) = P(v+a/2)-P(v-a/2) is fixed: L(v)=v_y.
 // Evaluate on coordinate axes. Cubic part already forced by C(a)=T.
 for(int i=0;i<4;i++){
  V u{},v{};u[i]=v[i]=1;for(int j=0;j<4;j++){u[j]=mod(u[j]+3*a[j]);v[j]=mod(v[j]-3*a[j]);}Q r=eval(u,0),s=eval(v,0);for(int j=0;j<46;j++)r[j]=mod(r[j]-s[j]);r[46]=T[mi[i][i][i]]+(i==1);r[46]%=5;if(!b.add(r))return false;
 }
 return true;
}

// global gauge: lex first independent triple of projected labels fixed to t=0
array<int,3> gp;
array<int,12> canon(V*y){
 // unique shear subtraction; exhaustive 5^3 tiny solve once per input
 V lin{};bool found=false;for(int n=0;n<125&&!found;n++){int x=n;for(int j=0;j<3;j++){lin[j]=x%5;x/=5;}bool ok=true;for(int k:gp){int r=0;for(int j=0;j<3;j++)r+=lin[j]*y[k][j];ok&=(mod(r-y[k][3])==0);}if(ok)found=true;}assert(found);
 array<int,12> t{};for(int i=0;i<12;i++){int r=y[i][3];for(int j=0;j<3;j++)r-=lin[j]*y[i][j];t[i]=mod(r);}int f=0;while(f<12&&!t[f])f++;if(f<12){int k=inv[t[f]];for(int&i:t)i=i*k%5;}return t;
}
int plus3(int a,int b){int out=0,m=1;for(int j=0;j<3;j++){out+=((a%5+b%5)%5)*m;a/=5;b/=5;m*=5;}return out;}
int plus6(int a,int b){return plus3(a%125,b%125)+125*plus3(a/125,b/125);}
int moment(const V&a){int out=0,m=1;for(int k=0;k<3;k++){int s=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)s+=a[i]*a[j]*T[mi[i][j][k]];out+=(s%5)*m;m*=5;}return out;}
vector<V> domains(const V*y,int g){
 Basis b;for(auto&K:cls[g]){b.add(poly(K,y));if(b.rank==18)break;}auto B=b.kernel();vector<V> ac;
 for(auto&d:dirs){int zs=possible(B,d,ys[g]);for(int z=1;z<5;z++)if(zs>>z&1){V a{};for(int i=0;i<4;i++)a[i]=mod(inv[z]*d[i]);if(pass(y,g,a))ac.push_back(a);}}
 return ac;
}

// Exact 625-bit subset-sum DP; suffix sum and covariance feasibility.
using Bits=array<uint64_t,10>;
int add625[625][625],neg625[625];
int add125[125][125],neg125[125];
int addstate(int a,int b){return add625[a%625][b%625]+625*add125[a/625][b/625];}
int negstate(int a){return neg625[a%625]+625*neg125[a/625];}
int addcode(int a,int b,int n){int c=0,m=1;for(int j=0;j<n;j++){c+=((a%5+b%5)%5)*m;a/=5;b/=5;m*=5;}return c;}
void prep(){for(int a=0;a<625;a++){for(int b=0;b<625;b++)add625[a][b]=addcode(a,b,4);for(int j=0;j<625;j++)if(add625[a][j]==0)neg625[a]=j;}for(int a=0;a<125;a++){for(int b=0;b<125;b++)add125[a][b]=addcode(a,b,3);for(int j=0;j<125;j++)if(add125[a][j]==0)neg125[a]=j;}}
void setbit(Bits&b,int x){b[x/64]|=1ull<<(x%64);}bool hit(const Bits&a,const Bits&b){for(int i=0;i<10;i++)if(a[i]&b[i])return true;return false;}
Bits shiftadd(const Bits&s,int a){Bits t=s;for(int i=0;i<10;i++){uint64_t w=s[i];while(w){int bit=__builtin_ctzll(w);setbit(t,add625[a][64*i+bit]);w&=w-1;}}return t;}
constexpr int N=78125;
struct Solver{
 vector<int>A,st,line;vector<Bits> bad,badproper;vector<vector<int>> subtract; vector<vector<vector<unsigned char>>> dp; int S=0,target=0;long long vis[14]={},prune[3]={};vector<int> path;int cap[625]={};
 Solver(const V*y,const vector<int>&a):A(a){
  for(int j=0;j<12;j++)S=add625[S][neg625[code(y[j])]];
  target=S+625*20; // sum T(a,a,-)=(0,4,0)
  set<int> F;for(int E:masks)if(E&&E!=4095){int s=0;for(int j=0;j<12;j++)if(E>>j&1)s=add625[s][neg625[code(y[j])]];assert(s!=0&&s!=S);F.insert(s);}F.insert(0);
  for(int a:A){V v{};int x=a;for(int i=0;i<4;i++){v[i]=x%5;x/=5;}int j=0;while(!v[j])j++;int k=inv[v[j]];V w=v;for(int&i:w)i=i*k%5;line.push_back(code(w));st.push_back(a+625*moment(v));
   Bits b{};for(int f:F)setbit(b,add625[f][neg625[a]]);bad.push_back(b);setbit(b,add625[S][neg625[a]]);badproper.push_back(b);
  }
  // suffix feasibility for every exact remaining length, state (sum,moment).
  int m=A.size();subtract.assign(m,vector<int>(N));for(int i=0;i<m;i++)for(int s=0;s<N;s++)subtract[i][s]=addstate(s,negstate(st[i]));
  dp.resize(m+1,vector<vector<unsigned char>>(14,vector<unsigned char>(N)));dp[m][0][0]=1;
  for(int i=m-1;i>=0;i--){dp[i][0][0]=1;for(int k=1;k<=13;k++){auto&cur=dp[i][k];auto&prev=dp[i][k-1];auto&next=dp[i+1][k];for(int s=0;s<N;s++)cur[s]=next[s]||prev[subtract[i][s]];}}
 }
 bool dfs(int depth,int start,int need,const Bits&s){vis[depth]++;if(depth==13){assert(need==0);return true;}int k=13-depth;
  for(int i=start;i<(int)A.size();i++){
   if(cap[line[i]]==4){prune[0]++;continue;} // 5 nonzero vectors in a line cannot be zero-sum-free
   int r=subtract[i][need];if(!dp[i][k-1][r]){prune[1]++;continue;}
   if(hit(s,depth==12?bad[i]:badproper[i])){prune[2]++;continue;}
   path.push_back(A[i]);cap[line[i]]++;auto t=shiftadd(s,A[i]);if(dfs(depth+1,i,r,t))return true;cap[line[i]]--;path.pop_back();
  }return false;
 }
 bool solve(){Bits b{};setbit(b,0);if(!dp[0][13][target])return false;return dfs(0,0,target,b);}
};


// Coverage: normalize the eleven outside labels for every omitted type.
// Cache by the entire annihilator basis (not just its dimension).
set<array<int,12>> exceptions(){
 set<array<int,12>> TT;
 bool found=false;for(int i=0;i<12&&!found;i++)for(int j=i+1;j<12&&!found;j++)for(int k=j+1;k<12&&!found;k++)if(det(ys[i],ys[j],ys[k])){gp={i,j,k};found=true;}assert(found);
 for(int g=0;g<12;g++){
  // Projected W-class span has rank 8; projection kernel has dimension 10.
  Basis projected;for(auto&K:cls[g])projected.add(poly(K,ys));assert(projected.rank==8);
  array<int,3> pivot{};found=false;for(int i=0;i<12&&!found;i++)for(int j=i+1;j<12&&!found;j++)for(int k=j+1;k<12&&!found;k++)if(i!=g&&j!=g&&k!=g&&det(ys[i],ys[j],ys[k])){pivot={i,j,k};found=true;}assert(found);
  vector<int> free;for(int i=0;i<12;i++)if(i!=g&&find(pivot.begin(),pivot.end(),i)==pivot.end())free.push_back(i);assert(free.size()==8);
  struct Pattern {array<int,12> t;bool eligible;};
  map<vector<R>,vector<Pattern>> cache;V y[12];copy(ys,ys+12,y);
  int eligible=0,other=0,eligible_bad=0,other_bad=0;array<int,21> ranks{};
  for(int n=0;n<390625;n++){
   int x=n;for(int i:free){y[i][3]=x%5;x/=5;}
   int f=0;while(f<8&&!y[free[f]][3])f++;if(f<8&&y[free[f]][3]!=1)continue;
   bool e=false;for(int i=0;i<12;i+=2)if(i/4!=g/4&&y[i][3]!=y[i+1][3])e=true;
   Basis b;for(auto&K:cls[g]){b.add(poly(K,y));if(b.rank==18)break;} // exact rank bound 8+10
   if(e){eligible++;ranks[b.rank]++;}else other++;
   auto B=b.kernel();if(b.rank==18){for(auto&v:B)for(int j=10;j<20;j++)assert(v[j]==0);}
   Pattern p{};for(int i=0;i<12;i++)p.t[i]=y[i][3];p.eligible=e;cache[B].push_back(p);
  }
  for(auto&[B,patterns]:cache){
   bool bad=false;for(auto&d:dirs){int zs=possible(B,d,ys[g]);for(int z=1;z<5;z++)if((zs>>z&1)&&!rigid(z,d,g))bad=true;}
   if(!bad)continue;
   for(auto p:patterns){if(p.eligible)eligible_bad++;else other_bad++;
    for(int i=0;i<12;i++)y[i][3]=p.t[i];
    // t_g does not occur in the avoiding classes and T ignores it.
    for(int tg=0;tg<5;tg++){y[g][3]=tg;TT.insert(canon(y));}
   }
  }
  cout<<"g="<<g<<" eligible="<<eligible<<" other="<<other<<" annihilators="<<cache.size()<<" eligible_bad="<<eligible_bad<<" other_bad="<<other_bad<<" ranks=";for(int i=0;i<=20;i++)if(ranks[i])cout<<i<<":"<<ranks[i]<<",";cout<<endl;
  assert(eligible==97500&&other==157&&eligible_bad==0);
 }
 return TT;
}
// DP on projected total and three covariance coordinates, 5^6 states.
bool projection_possible(const vector<int>&p){
 vector<int> states;for(int i:p){V a{};int x=i;for(int k=0;k<3;k++){a[k]=x%5;x/=5;}states.push_back(i+125*moment(a));}
 vector<bool> dp(15625),ndp(15625);dp[0]=true;
 for(int n=0;n<13;n++){fill(ndp.begin(),ndp.end(),false);for(int s=0;s<15625;s++)if(dp[s])for(int a:states)ndp[plus6(s,a)]=true;swap(dp,ndp);}
 return dp[3+125*20];
}
int main(){qinit();prep();auto TT=exceptions();cout<<"global exceptional lifts="<<TT.size()<<endl;assert(TT.size()==213);
 // Outside this finite set, all pair projections are rigid. Verify their budget directly too.
 vector<int> rigidP={9,16,31,35,106,110};assert(!projection_possible(rigidP));
 int span4=0,allrigid=0,dpbad=0,terminal=0;map<vector<int>,bool> cache;
 for(auto t:TT){
  V y[12];copy(ys,ys+12,y);for(int i=0;i<12;i++)y[i][3]=t[i];
  if(none_of(t.begin(),t.end(),[](int x){return x!=0;}))continue; // span three is the separate swap branch
  span4++;
  set<int> projs,fullA;for(int g=0;g<12;g++)for(auto a:domains(y,g)){projs.insert(code(a)%125);fullA.insert(code(a));}
  vector<int> p(projs.begin(),projs.end());
  if(includes(rigidP.begin(),rigidP.end(),p.begin(),p.end())){allrigid++;continue;}
  if(!cache.count(p))cache[p]=projection_possible(p);
  if(!cache[p]){dpbad++;continue;}
  terminal++;Solver sol(y,vector<int>(fullA.begin(),fullA.end()));bool ok=sol.solve();
  cout<<"TERMINAL t=";for(int i:t)cout<<i;cout<<" domain="<<fullA.size()<<" S="<<sol.S<<" PASS="<<ok<<" visits=";for(auto v:sol.vis)cout<<v<<",";cout<<" prunes=";for(auto v:sol.prune)cout<<v<<",";cout<<endl;
  if(ok){cerr<<"unexpected survivor:";for(int a:sol.path)cerr<<" "<<a;cerr<<endl;return 1;}
 }
 cout<<"span4="<<span4<<" allrigid="<<allrigid<<" projection_rejected="<<dpbad<<" terminal_rejected="<<terminal<<endl;
 assert(span4==212&&allrigid==189&&dpbad==10&&terminal==13);
 cout<<"PASS: no full-singleton-span rank-three compression in the normal form"<<endl;return 0;
}
