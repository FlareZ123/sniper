#include <bits/stdc++.h>
using namespace std;using U=uint32_t;
// Exact game on blowups of a graph, including both true and false twins.
struct GroupSolver {
 struct Node{int a,b,w,da,db;};
 vector<int> size,clique,mul,rad;vector<vector<Node>> tab;vector<U> adj;
 vector<uint8_t> mem;int g,n,totalStates;
 GroupSolver(vector<U> a,vector<int> s,vector<int> c):size(s),clique(c),adj(a){g=s.size();n=accumulate(s.begin(),s.end(),0);totalStates=1;for(int z:s){mul.push_back(totalStates);int r=(z+1)*(z+2)/2;rad.push_back(r);totalStates*=r;vector<Node> t;int index[30][30];for(int i=0;i<=z;i++)for(int j=0;j<=z-i;j++){index[i][j]=t.size();t.push_back({i,j,z-i-j,0,0});}for(auto& x:t)if(x.w){x.da=index[x.a+1][x.b]-index[x.a][x.b];x.db=index[x.a][x.b+1]-index[x.a][x.b];}tab.push_back(t);}mem.assign(totalStates,255);}
 static int value(int c,int player){return player?(c&15):(c>>4);}
 int score(int c,int p){return 16*value(c,p)+value(c,1-p);}
 uint8_t f(int key,int whites){if(!whites)return 0;auto &cache=mem[key];if(cache!=255)return cache;int mover=(n-whites)&1;Node nodes[20];U W=0,own=0,opp=0;for(int i=0;i<g;i++){nodes[i]=tab[i][key/mul[i]%rad[i]];if(nodes[i].w)W|=1u<<i;}
 for(int i=0;i<g;i++){auto x=nodes[i];if(x.a+x.b==0)continue;U neighbors=adj[i]|(clique[i]?1u<<i:0);int sum=0,target=-1;while(neighbors){int j=__builtin_ctz(neighbors);neighbors&=neighbors-1;if(nodes[j].w){sum+=nodes[j].w;target=j;if(sum>1)break;}}if(sum!=1)continue;if(mover?x.b:x.a)own|=1u<<target;if(mover?x.a:x.b)opp|=1u<<target;}
 U safe=W&~(own|opp),allowed=own|(safe?safe:W);int best=-1,bs=-1,inc=mover?1:16;while(allowed){int i=__builtin_ctz(allowed);allowed&=allowed-1;auto x=nodes[i];int c=f(key+mul[i]*(mover?x.db:x.da),whites-1)+(own>>i&1?inc:0);int sc=score(c,mover);if(sc>bs)best=c,bs=sc;}assert(best>=0&&best<255);return cache=best;}
 int go(){return f(0,n);}
};
int Z(const vector<U>& a){int n=a.size(),best=n;U all=(1u<<n)-1;for(U s=1;s<=all;s++){int k=__builtin_popcount(s);if(k>=best)continue;U w=all^s;while(w){U f=0,c=all^w;while(c){int i=__builtin_ctz(c);c&=c-1;U x=a[i]&w;if(x&&!(x&(x-1)))f|=x;}if(!f)break;w^=f;}if(!w)best=k;}return best;}
int total(int v){return (v>>4)+(v&15);}string graph6(const vector<U>& a){string s(1,char(63+a.size()));int x=0,k=0;for(int j=1;j<(int)a.size();j++)for(int i=0;i<j;i++){x=(x<<1)|bool(a[i]&(1u<<j));if(++k==6){s+=char(x+63);x=k=0;}}if(k)s+=char((x<<(6-k))+63);return s;}
bool complete(const vector<U>&a){for(auto x:a)if(__builtin_popcount(x)!=a.size()-1)return false;return true;}
bool star(const vector<U>&a){int n=a.size(),center=0;for(auto x:a){int d=__builtin_popcount(x);if(d==n-1)center++;else if(d!=1)return false;}return center==1;}
struct Record {vector<U>a;int z,f;};
int solve(const vector<U>&a){int n=a.size();return total(GroupSolver(a,vector<int>(n,1),vector<int>(n,0)).go());}
int join(const vector<U>&a,const vector<U>&b){int n=a.size(),m=b.size();vector<U> adj=a;vector<int>s(n,1),c(n,0);vector<U> bg;vector<int> bs,bc;
 if(complete(b)){bg={0};bs={m};bc={1};}else if(star(b)){bg={2,1};bs={1,m-1};bc={0,0};}else{bg=b;bs=vector<int>(m,1);bc=vector<int>(m,0);}int g=bg.size();for(int i=0;i<n;i++)adj[i]|=((1u<<g)-1)<<n;for(int i=0;i<g;i++)adj.push_back(((1u<<n)-1)|(bg[i]<<n));s.insert(s.end(),bs.begin(),bs.end());c.insert(c.end(),bc.begin(),bc.end());return total(GroupSolver(adj,s,c).go());}
int main(int argc,char**argv){if(argc!=3)return 2;vector<Record> exceptional,all;int maxn=atoi(argv[1]);if(maxn<3||maxn>8)return 2;for(int n=3;n<=maxn;n++){ifstream in(string(argv[2])+to_string(n)+".txt");if(!in)return 2;int ct=0,mg=-1,h=0;vector<U>a(n);while(in>>a[0]){for(int j=1;j<n;j++)in>>a[j];++ct;int z=Z(a),f=solve(a),gap=n-f-z;if(gap>mg){mg=gap;cerr<<"n="<<n<<" gap="<<mg<<" at "<<ct<<" "<<graph6(a)<<"\n";}if(gap>=2){++h;all.push_back({a,z,f});}assert(f>=1);if(f==1){assert(complete(a)||(star(a)&&(n==3||n%2==0)));exceptional.push_back({a,z,f});}assert(n-f<=2*z);}assert(mg<=2);cout<<"n="<<n<<" count="<<ct<<" maxgap="<<mg<<" gap>=2="<<h<<endl;}
 map<pair<int,bool>,Record> ex;for(auto &r:exceptional)ex.emplace(make_pair(r.a.size(),complete(r.a)),r);exceptional.clear();for(auto&[k,r]:ex)exceptional.push_back(r);
 cout<<"exceptional types="<<exceptional.size()<<"\n";
 int tested=0;for(auto &r:all)for(auto &e:exceptional){int f=join(r.a,e.a);++tested;if(f>r.f+e.f){cout<<"FAIL "<<graph6(r.a)<<" "<<graph6(e.a)<<" F="<<r.f<<","<<e.f<<","<<f<<endl;return 1;}}cout<<"explicit joins="<<tested<<" all pass"<<endl;}
