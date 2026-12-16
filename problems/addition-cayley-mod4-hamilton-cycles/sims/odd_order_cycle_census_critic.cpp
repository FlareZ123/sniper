// Exact bounded census of odd-order cyclic addition Cayley Hamilton cycles.
// Build: g++ -O3 -std=c++17 odd_order_cycle_census_critic.cpp -o census
// Run ./census (keep assertions enabled). 0/1/-1 = impossible/witness/unknown.
#include <bits/stdc++.h>
using namespace std;
struct Solver {
 int n; vector<pair<int,int>> E; vector<vector<int>> inc; long long nodes=0; long long cap=2000000; vector<int8_t> witness;
 Solver(int n, int a,int b):n(n),inc(n){for(int u=0;u<n;u++)for(int s:{0,a,b}){int v=(s-u+n)%n;if(v>u){int i=E.size();E.push_back({u,v});inc[u].push_back(i);inc[v].push_back(i);}}}
 int find(vector<int>& p,int x){while(p[x]!=x)x=p[x];return x;}
 bool prop(vector<int8_t>& st){bool changed=true;while(changed){changed=false;for(int u=0;u<n;u++){int sel=0,free=0;for(int e:inc[u]){sel+=st[e]==1;free+=st[e]==-1;}if(sel>2||sel+free<2)return false;if(free&&(sel==2||sel+free==2)){int x=(sel==2?0:1);for(int e:inc[u])if(st[e]==-1){st[e]=x;changed=true;}}}}
 vector<int> p(n),sz(n,1);iota(p.begin(),p.end(),0);for(int e=0;e<(int)E.size();e++)if(st[e]==1){auto [u,v]=E[e];int a=find(p,u),b=find(p,v);if(a==b){if(sz[a]<n)return false;}else{if(sz[a]<sz[b])swap(a,b);p[b]=a;sz[a]+=sz[b];}}return true;}
 int dfs(vector<int8_t> st){if(++nodes>cap)return -1;if(!prop(st))return 0;int best=-1,score=4;for(int u=0;u<n;u++){int f=0,sel=0;for(int e:inc[u]){f+=st[e]==-1;sel+=st[e]==1;}if(f&&f<score){best=u;score=f;}}if(best<0){witness=st;return 1;}for(int e:inc[best])if(st[e]==-1){auto ns=st;ns[e]=0;int r=dfs(move(ns));if(r!=0)return r;}return 0;}
 int solve(){int r=dfs(vector<int8_t>(E.size(),-1));if(r==1){vector<vector<int>> adj(n);for(int e=0;e<(int)E.size();e++)if(witness[e]==1){auto [u,v]=E[e];adj[u].push_back(v);adj[v].push_back(u);}for(auto& a:adj)assert(a.size()==2);set<int> seen;int u=0,prev=-1;while(seen.insert(u).second){int v=(adj[u][0]==prev?adj[u][1]:adj[u][0]);prev=u;u=v;}assert(u==0&&seen.size()==(size_t)n);}return r;}
};
int inv(int a,int n){for(int i=1;i<n;i++)if((long long)a*i%n==1)return i;return -1;}
int canon(int n,int b){int m=b;int s[3]={0,1,b};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){int k=3-i-j;int d=(s[j]-s[i]+n)%n;int v=inv(d,n);if(v>=0)m=min(m,(int)((long long)(s[k]-s[i]+n)*v%n));}return m;}
bool prime(int n){for(int i=2;i*i<=n;i++)if(n%i==0)return false;return true;}
int main(){long long total=0,maxnodes=0,hard=0,primecount=0;int mxn=0,mxa=0,mxb=0,fail=0;for(int n=5;n<=257;n+=4){if(n>201&&!prime(n))continue;int cases=0,nh=0,nf=0;auto run=[&](int a,int b,bool h){Solver s(n,a,b);int ans=s.solve();assert(ans!=-1);cases++;total++;hard+=h;nh+=h;primecount+=prime(n);if(s.nodes>maxnodes){maxnodes=s.nodes;mxn=n;mxa=a;mxb=b;}if(ans==0){cout<<"FAIL "<<n<<" "<<a<<" "<<b<<" nodes "<<s.nodes<<endl;nf++;fail++;assert(n==21&&a==1&&b==5);}};for(int b=2;b<n;b++)if(canon(n,b)==b)run(1,b,false);set<pair<int,int>> seen;for(int a=2;a<n;a++)for(int b=a+1;b<n;b++){if(gcd(n,gcd(a,b))!=1||gcd(n,a)==1||gcd(n,b)==1||gcd(n,b-a)==1||seen.count({a,b}))continue;run(a,b,true);int s[3]={0,a,b};for(int i=0;i<3;i++)for(int u=1;u<n;u++)if(gcd(n,u)==1){int x=(long long)(s[(i+1)%3]-s[i]+n)*u%n,y=(long long)(s[(i+2)%3]-s[i]+n)*u%n;if(x>y)swap(x,y);seen.insert({x,y});}}cout<<n<<" "<<cases<<" "<<nh<<" "<<nf<<endl;}assert(fail==1);cout<<"total "<<total<<" hard "<<hard<<" prime "<<primecount<<" maxnodes "<<maxnodes<<" ("<<mxn<<","<<mxa<<","<<mxb<<")"<<endl;
 // Source p.87 prints p=53 but the listed orbit is modulo 59.
 vector<int> failures59;for(int b=2;b<59;b++)if(canon(59,b)==b){Solver s(59,1,b);int ans=s.solve();assert(ans!=-1);if(ans==0)failures59.push_back(b);}
 assert((failures59==vector<int>{3,4}));cout<<"59 failing normalized representatives: 3 4\n";
}
