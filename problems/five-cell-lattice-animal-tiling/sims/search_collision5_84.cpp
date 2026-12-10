// Exact positive-cover generator for arbitrary five-point residue inputs.
// Input: ten integers (five pairs), coordinates 0,...,M-1.
// Output: input, quotient index n, HNF and tile placements (if n>0).
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Lat{int a,b,c,n; vector<array<int,4>> map;};
int mod(int x,int a){x%=a;return x<0?x+a:x;}
vector<Lat> lats;
void init(int M,int maxidx){for(int n=5;n<=maxidx;n+=5)if((M*M)%n==0)for(int a=1;a<=n;a++)if(n%a==0)for(int b=0;b<a;b++){int c=n/a;if(M%a||M%c||((M/c)*b)%a)continue;Lat L{a,b,c,n,{}};L.map.resize(M*M);for(int x=0;x<M;x++)for(int y=0;y<M;y++){int X=x,Y=y;for(int r=0;r<4;r++){int rem=mod(Y,c),q=(Y-rem)/c;L.map[x*M+y][r]=mod(X-q*b,a)+a*rem;int z=X;X=-Y;Y=z;}}lats.push_back(move(L));}}
long long nodes; int cap=100000;
bool dfs(U m,U full,vector<vector<U>>&inc,unordered_set<U>&bad,vector<U>&sol){if(m==full)return true;if(++nodes>cap)return false;if(bad.count(m))return false;U rem=full^m;vector<U> best;int minsz=10000;while(rem){int p=__builtin_ctzll(rem);rem&=rem-1;vector<U> opts;for(U v:inc[p])if(!(m&v))opts.push_back(v);if(opts.empty()){bad.insert(m);return false;}if((int)opts.size()<minsz){minsz=opts.size();best=move(opts);if(minsz==1)break;}}for(U v:best)if(dfs(m|v,full,inc,bad,sol)){sol.push_back(v);return true;}bad.insert(m);return false;}
int solve(array<int,5>A,int M,ostream&out){for(auto &L:lats){int a=L.a,b=L.b,c=L.c,n=L.n;
 vector<vector<U>>inc(n);unordered_map<U,array<int,3>> masks;
 for(int r=0;r<4;r++){array<int,5>p;for(int j=0;j<5;j++)p[j]=L.map[A[j]][r];U chk=0;for(int j=0;j<5;j++)chk|=U(1)<<p[j];if(__builtin_popcountll(chk)!=5)continue;
 for(int x=0;x<a;x++)for(int y=0;y<c;y++){U m=0;for(int q:p){int X=q%a+x,Y=q/a+y;if(Y>=c){Y-=c;X-=b;}m|=U(1)<<(mod(X,a)+a*Y);}masks[m]={r,x,y};}}
 for(auto [m,unused]:masks){U w=m;while(w){int p=__builtin_ctzll(w);w&=w-1;inc[p].push_back(m);}}
 nodes=0;unordered_set<U>bad;vector<U> sol;if(dfs(0,(U(1)<<n)-1,inc,bad,sol)){out<<a<<' '<<b<<' '<<c;for(U v:sol)for(int z:masks[v])out<<' '<<z;return n;}
 }return 0;}
int main(int argc,char**argv){if(argc<3)return 2;int M=atoi(argv[1]),maxidx=atoi(argv[2]);if(M<=0||maxidx<5||maxidx>60)return 2;if(argc>3)cap=atoi(argv[3]);init(M,maxidx);cerr<<"lat "<<lats.size()<<"\n";map<int,long long> hist;int x,y;while(cin>>x>>y){array<int,5>A;if(x<0||y<0||x>=M||y>=M)return 2;A[0]=x*M+y; for(int j=1;j<5;j++){if(!(cin>>x>>y)||x<0||y<0||x>=M||y>=M)return 2;A[j]=x*M+y;}ostringstream ss;int n=solve(A,M,ss);hist[n]++;for(int q:A)cout<<q/M<<' '<<q%M<<' ';cout<<n;if(n)cout<<' '<<ss.str();cout<<'\n';}for(auto [n,c]:hist)cerr<<n<<" "<<c<<"\n";}
