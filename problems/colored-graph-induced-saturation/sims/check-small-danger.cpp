// Compile: g++ -O3 -std=c++17 check-small-danger.cpp -o check-small-danger
// Run for n=4,5,6,7 and q=4,5.
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
constexpr int M=12;
int n,q,H[M][M],eid[M][M],m,ep[M*M][2],f[M],R0,R1,oldc=0,crossc,d;
int twinmask[M],crossv[M],repeatv[M];bool varied=false;
long long tests=0,uniqueH=0,passed=0,failed=0,extra=0,varpassed=0;
U E[8],ALL;unordered_set<U>seen;struct Cut{U cross,root;int s,r;};vector<Cut>cuts;
int pc(U x){return __builtin_popcountll(x);}
bool newlabel(int x){return x<n&&x!=R0&&x!=R1;}
bool dfs(int p,int nr,int roots){
 if(p==n)return nr>0;
 for(int x=0;x<=n;x++){
  bool nw=newlabel(x);if(!nw&&!nr&&p==n-1)continue;
  if((x==R0&&(roots&1))||(x==R1&&(roots&2)))continue;
  bool ok=true;
  for(int j=0;j<p;j++){
   int y=f[j],k=-1;
   if(nw||newlabel(y)){
    if(x==n||y==n)k=varied?crossv[x==n?y:x]:crossc;
    else if(x==y)k=varied?repeatv[x]:d;
    else k=H[x][y];
   }else if(x!=n&&y!=n)k=oldc;
   if(k>=0&&k!=H[p][j]){ok=false;break;}
  }
  if(ok){f[p]=x;if(dfs(p+1,nr+nw,roots|(x==R0?1:x==R1?2:0)))return true;}
 }
 return false;
}
void twins(){
 for(int i=0;i<n;i++){twinmask[i]=0;for(int j=0;j<n;j++)if(i!=j){
  bool yes=true;for(int k=0;k<n;k++)if(k!=i&&k!=j&&H[i][k]!=H[j][k]){yes=false;break;}
  if(yes)twinmask[i]|=1<<H[i][j];
 }}
}
bool fix(int b){
 twins();
 for(int e=0;e<m;e++)if(H[ep[e][0]][ep[e][1]]==b){
  R0=ep[e][0];R1=ep[e][1];
  for(crossc=0;crossc<q;crossc++)for(d=0;d<q;d++)
   if(!((twinmask[R0]|twinmask[R1])>>d&1)){tests++;if(!dfs(0,0,0))return true;}
 }
 return false;
}
// All a-dangerous colorings are generated modulo the canonical first cut.
void check(){
 for(int c=0;c<q;c++)if(!E[c])return;
 U h=0;string w;
 for(int i=0;i<m;i++)for(int c=0;c<q;c++)if(E[c]>>i&1){
  h=h*q+c;w+=char('0'+c);H[ep[i][0]][ep[i][1]]=H[ep[i][1]][ep[i][0]]=c;break;
 }
 if(!seen.insert(h).second)return;
 uniqueH++;if(fix(1)){passed++;return;}
 failed++;cerr<<"FAIL "<<w<<"\n";exit(1);
}
void freecolor(U rem){
 if(!rem){check();return;}
 U bit=rem&-rem;for(int c=0;c<q;c++){E[c]|=bit;freecolor(rem^bit);E[c]^=bit;}
}
long long cutleaves=0;
void rec(int c,U used){
 if(c==q){cutleaves++;freecolor(ALL^used);return;}
 int remaining=q-c-1;
 for(auto C:cuts){
  if((C.cross&used)||(C.root&(used^E[0]))||(C.root&C.cross))continue;
  U prev0=E[0];E[0]|=C.root;E[c]=C.cross;U now=used|C.cross|C.root;
  if(pc(ALL^now)>=remaining*(n-3))rec(c+1,now);
  E[0]=prev0;E[c]=0;
 }
}
int main(int argc,char**argv){
 if(argc!=3)return 2;n=atoi(argv[1]);q=atoi(argv[2]);
 if(n<4||n>7||q<4||q>5)return 2;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){eid[i][j]=eid[j][i]=m;ep[m][0]=i;ep[m++][1]=j;}
 ALL=(1ULL<<m)-1;int V=(1<<n)-1;
 for(int r=0;r<=V;r++)if(pc(r)<=2){
  int A=V^r;U rm=0;
  if(pc(r)==2){int i=__builtin_ctz(r),j=__builtin_ctz(r&(r-1));rm=1ULL<<eid[i][j];}
  for(int s=(A-1)&A;s;s=(s-1)&A){
   int t=A^s;if(s>t)continue;U cr=0;
   for(int i=0;i<n;i++)if(s>>i&1)for(int j=0;j<n;j++)if(t>>j&1)cr|=1ULL<<eid[i][j];
   cuts.push_back({cr,rm,s,r});
  }
 }
 for(int nr=0;nr<=2;nr++)for(int ns=1;ns<=(n-nr)/2;ns++){
  int r=((1<<nr)-1)<<(n-nr),s=(1<<ns)-1,t=V^r^s;U cr=0,rm=0;
  for(int i=0;i<n;i++)if(s>>i&1)for(int j=0;j<n;j++)if(t>>j&1)cr|=1ULL<<eid[i][j];
  if(nr==2)rm=1ULL<<eid[n-2][n-1];
  E[0]=cr|rm;rec(1,E[0]);
 }
 cerr<<"n="<<n<<" q="<<q<<" cutleaves="<<cutleaves<<" unique="<<uniqueH<<" uniform="<<passed<<" variable="<<varpassed<<" fail="<<failed<<" tests="<<tests<<"\n";
 long long expected[4][4]={{18,12,12,60},{120,108,108,780},{306,1362,1362,10174},{624,51600,51600,402148}};
 if(q==5)return cutleaves||uniqueH||passed||tests;
 auto a=expected[n-4];
 return !(cutleaves==a[0]&&uniqueH==a[1]&&passed==a[2]&&tests==a[3]&&!failed);
}
