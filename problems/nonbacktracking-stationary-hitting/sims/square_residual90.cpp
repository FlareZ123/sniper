// Exact four-port response census for the only remaining square profiles.
// C++17, no libraries beyond the standard library. All pruning is proved in
// q1-short-cycles-agent90.md. No randomization, numerical test, or time cutoff.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using J=__int128_t;
struct Target {int m,den,diag,adj,opp;};
constexpr Target T[]={{29,32,25,11,17},{30,45,37,18,17},{31,140,117,65,33},{32,143,118,77,14}};
int r; vector<int> masks; int rem[10], adj[10], P[4];
I patterns,graphs,connectedGraphs,matches,fullMatches; array<I,4> candcnt{}, responsecnt{}, passcnt{};
int pc(int x){return __builtin_popcount((unsigned)x);}
int first(int x){return __builtin_ctz((unsigned)x);}
int entry(const Target&t,int i,int j){return i==j?t.diag:(i-j+4)%4==2?t.opp:t.adj;}

// Bareiss elimination on a grounded SPD matrix with one integer RHS.
// Returns det and det*A^{-1}b. Zero pivot means the network is singular.
I solve(int bmask,array<I,10>& y){
 I a[10][11]={};for(int i=0;i<r;i++){a[i][i]=3;a[i][r]=(bmask>>i)&1;
   for(int j=0;j<r;j++)if(adj[i]>>j&1)a[i][j]=-1;}
 I prev=1;
 for(int k=0;k<r-1;k++){
   I p=a[k][k];if(!p)return 0;assert(p>0);
   for(int i=k+1;i<r;i++){
     I q=a[i][k];for(int j=k+1;j<=r;j++){
       I v=a[i][j]*p-q*a[k][j];assert(v%prev==0);a[i][j]=v/prev;
     }a[i][k]=0;
   }prev=p;
 }
 I det=a[r-1][r-1];if(!det)return 0;assert(det>0);
 for(int i=r-1;i>=0;i--){I v=det*a[i][r];for(int j=i+1;j<r;j++)v-=a[i][j]*y[j];assert(v%a[i][i]==0);y[i]=v/a[i][i];}
 return det;
}
I prod(int p,const array<I,10>& y){I v=0;while(p){int j=first(p);p&=p-1;v+=y[j];}return v;}

// Matrix-tree determinant of the complete cubic graph or an edge-deletion.
I tau(const vector<vector<int>>& M){int n=M.size()-1;J A[17][17]={};
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)A[i][j]=i==j?accumulate(M[i].begin(),M[i].end(),0):-M[i][j];
 J prev=1;
 for(int k=0;k<n-1;k++){
   J p=A[k][k];if(!p)return 0;assert(p>0);
   for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){J v=A[i][j]*p-A[i][k]*A[k][j];assert(v%prev==0);A[i][j]=v/prev;}
   for(int i=k+1;i<n;i++)A[i][k]=0;
   prev=p;
 }
 assert(A[n-1][n-1]>=0 && A[n-1][n-1]<((J)1<<62));return (I)A[n-1][n-1];
}

// If the prescribed response is attained, test the full global length criterion.
void full(int t){
 const int n=8+r,m=T[t].m;
 vector<vector<int>> H(n,vector<int>(n));
 auto add=[&](int i,int j){assert(!H[i][j]&&i!=j);H[i][j]=H[j][i]=1;};
 for(int i=0;i<4;i++){add(i,(i+1)%4);add(i,4+i);}
 for(int i=0;i<r;i++){
   for(int j=0;j<4;j++)if(masks[i]>>j&1)add(4+j,8+i);
   for(int j=i+1;j<r;j++)if(adj[i]>>j&1)add(8+i,8+j);
 }
 for(auto& row:H)assert(accumulate(row.begin(),row.end(),0)==3);
 I D=tau(H);assert(D>0);int sum=0;vector<array<int,3>> witness;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(H[i][j]){
   H[i][j]=H[j][i]=0;I de=tau(H);H[i][j]=H[j][i]=1;
   I z=m*(3*de-D); // m*(2D-3*(D-de))
   if(z!=3*D && z!=6*D)return;
   int l=z/(3*D);sum+=l;witness.push_back({i,j,l});
   if(i<4 && j<4 && l!=2)return;
   if(i<4 && j==i+4 && l!=1)return;
 }
 assert(sum==m);fullMatches++;passcnt[t]++;
 cout<<"FULL m="<<m<<" n="<<n<<" tau="<<D<<" edges=";
 for(auto e:witness)cout<<e[0]<<","<<e[1]<<","<<e[2]<<";";
 cout<<"\n";
}

void test(int cand){
 graphs++;
 // Every component must meet the port set (grounding condition).
 int seen=P[0]|P[1]|P[2]|P[3], todo=seen;
 while(todo){int j=first(todo);todo&=todo-1;int add=adj[j]&~seen;seen|=add;todo|=add;}
 if(seen!=((1<<r)-1))return;
 connectedGraphs++;
 array<I,10> y{};I D=solve(P[0],y);assert(D>0);
 for(int t=0;t<4;t++)if(cand>>t&1){
   candcnt[t]++;
   for(int j=0;j<4;j++)if(prod(P[j],y)*T[t].den!=D*entry(T[t],j,0)){cand&=~(1<<t);break;}
 }
 if(!cand)return;
 for(int i=1;i<4 && cand;i++){
   I D2=solve(P[i],y);assert(D==D2);
   for(int t=0;t<4;t++)if(cand>>t&1)for(int j=i;j<4;j++)if(prod(P[j],y)*T[t].den!=D*entry(T[t],j,i)){cand&=~(1<<t);break;}
 }
 for(int t=0;t<4;t++)if(cand>>t&1){
   matches++;responsecnt[t]++;cout<<"RESPONSE m="<<T[t].m<<" r="<<r<<" masks=";
   for(int x:masks)cout<<x<<",";
   cout<<" adj=";for(int i=0;i<r;i++)cout<<adj[i]<<",";
   cout<<" det="<<D<<"\n";
   full(t);
 }
}

void fill(int i,int cand);
void pick(int i,int j,int left,int cand){
 if(!left){fill(i+1,cand);return;}
 int opts=0;for(int k=j;k<r;k++)if(rem[k]&&!(masks[i]&masks[k])&&!(adj[i]&adj[k]))opts|=1<<k;
 if(pc(opts)<left)return;
 while(opts){int k=first(opts);opts&=opts-1;
   rem[i]--;rem[k]--;adj[i]|=1<<k;adj[k]|=1<<i;
   pick(i,k+1,left-1,cand);
   rem[i]++;rem[k]++;adj[i]^=1<<k;adj[k]^=1<<i;
   if(pc(opts)<left)break;
 }
}
void fill(int i,int cand){while(i<r&&rem[i]==0)i++;if(i==r){test(cand);return;}pick(i,i+1,rem[i],cand);}

bool canonical(const vector<int>& a){
 for(int s=0;s<4;s++)for(int sign:{1,-1}){
   vector<int>b;for(int x:a){int y=0;for(int i=0;i<4;i++)if(x>>i&1)y|=1<<((s+sign*i+4)%4);b.push_back(y);}sort(b.begin(),b.end());if(b<a)return false;
 }return true;
}
void start(const vector<int>& a){
 if(!canonical(a))return;
 masks=a;fill_n(P,4,0);fill_n(adj,10,0);
 for(int i=0;i<r;i++){rem[i]=3-pc(a[i]);for(int j=0;j<4;j++)if(a[i]>>j&1)P[j]|=1<<i;}
 for(int j=0;j<4;j++)assert(pc(P[j])==2);
 int cand=0,E=3*(8+r)/2;
 for(int t=0;t<4;t++)if(E+4<=T[t].m&&T[t].m<=2*E-4)cand|=1<<t;
 if(!cand)return;
 patterns++;fill(0,cand);
}
void gen(int i,int low,array<int,4> left,vector<int>& a){
 int tot=accumulate(left.begin(),left.end(),0);
 if(tot>3*(r-i))return;
 if(i==r){if(!tot)start(a);return;}
 for(int x=low;x<16;x++)if(pc(x)<=3){
   auto b=left;bool ok=true;for(int j=0;j<4;j++)if(x>>j&1){if(!b[j])ok=false;b[j]--;}
   if(!ok)continue;
   a.push_back(x);gen(i+1,x,b,a);a.pop_back();
 }
}
int main(){
 for(r=4;r<=10;r+=2){patterns=graphs=connectedGraphs=matches=fullMatches=0;candcnt.fill(0);responsecnt.fill(0);passcnt.fill(0);
   vector<int>a;gen(0,0,{2,2,2,2},a);
   cout<<"r="<<r<<" patterns="<<patterns<<" graphs="<<graphs<<" connected="<<connectedGraphs<<" response="<<matches<<" full="<<fullMatches<<"\n";
   for(int t=0;t<4;t++)cout<<" m="<<T[t].m<<" firstsolve="<<candcnt[t]<<" response="<<responsecnt[t]<<" full="<<passcnt[t]<<"\n";
   cout.flush();
 }
}
