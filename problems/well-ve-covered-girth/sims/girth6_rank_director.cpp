#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=uint64_t; using I=long long;
int pop(U x){return __builtin_popcountll(x);}int pos(U x){return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
struct Test {
 int n; vector<pair<int,int>> E; vector<U> A,C; int size=-1; U first=0,other=0; I leaves=0;
 Test(int n, vector<pair<int,int>> E):n(n),E(E),A(n) {for(auto [a,b]:E){A[a]|=bit(b);A[b]|=bit(a);}for(auto [a,b]:E)C.push_back(A[a]|A[b]|bit(a)|bit(b));sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());vector<U> D; for(U c:C){bool ok=true;for(U d:C)if(c!=d&&(c&d)==d){ok=false;break;}if(ok)D.push_back(c);}C=D;}
 // return true exactly when a different-cardinality minimal transversal has been found
 bool dfs(U S,U F,bool indep){U priv=0,pivot=0; int best=100;for(U c:C){U h=c&S;if(!h){U p=c&~F;int s=pop(p);if(!s)return false;if(s<best){best=s;pivot=p;}}else if(!(h&(h-1)))priv|=h;}
 if(S&~priv)return false;
 if(!pivot){++leaves;int s=pop(S);if(size<0){size=s;first=S;}else if(s!=size){other=S;return true;}return false;}
 while(pivot){U v=pivot&-pivot;pivot^=v;int i=pos(v);if(dfs(S|v,F|v|(indep?A[i]:0),indep))return true;F|=v;}return false;
 }
};
// graph of a weighted core, all subdivision interiors distinct
struct Core {int b,r;vector<pair<int,int>> E; vector<int> L; vector<vector<int>> perms; I cores=0,weighted=0,g6=0,bip=0,wvc=0,proper=0; vector<pair<int,int>> slots;
 Core(int b,int r):b(b),r(r){for(int a=0;a<b;a++)for(int c=a;c<b;c++)slots.emplace_back(a,c);}
 void weights(int i){if(i==(int)E.size()){
    ++weighted; int n=b; vector<pair<int,int>> edges;
    for(int k=0;k<(int)E.size();k++){auto[a,c]=E[k];int p=a;for(int z=1;z<L[k];z++){edges.emplace_back(p,n);p=n++;}edges.emplace_back(p,c);}
    assert(n<64);vector<vector<int>> A(n);for(auto[a,c]:edges){A[a].push_back(c);A[c].push_back(a);}
    // girth by BFS from each vertex, and bipartiteness by first BFS
    int g=100;bool isbip=true;vector<int>d(n),p(n),q(n);for(int root=0;root<n;root++){fill(d.begin(),d.end(),-1);fill(p.begin(),p.end(),-1);int h=0,t=0;d[root]=0;q[t++]=root;while(h<t){int x=q[h++];for(int y:A[x])if(d[y]<0){d[y]=d[x]+1;p[y]=x;q[t++]=y;}else if(p[x]!=y&&p[y]!=x){g=min(g,d[x]+d[y]+1);if(root==0&&((d[x]^d[y])&1)==0)isbip=false;}}if(g<6)return;}if(g!=6)return;++g6;if(isbip){++bip;return;}
    Test T(n,edges);if(T.dfs(0,0,true))return;assert(T.size>=0);++wvc;I ind=T.leaves;T.leaves=0;bool pr=T.dfs(0,0,false);if(pr)++proper;
    cout<<"WVC r="<<r<<" b="<<b<<" n="<<n<<" proper="<<pr<<" size="<<T.size<<" ind="<<ind<<" edges=";for(int k=0;k<(int)E.size();k++)cout<<E[k].first<<","<<E[k].second<<":"<<L[k]<<";";if(pr)cout<<" other="<<T.other;cout<<"\n";return;
 }
 auto[a,c]=E[i];int lo=a==c?3:1,hi=a==c?9:8;
 if(i&&E[i]==E[i-1])lo=max(lo,L[i-1]);if(i&&E[i]==E[i-1]&&L[i-1]==1)lo=max(lo,2);
 for(int l=lo;l<=hi;l++){if(a!=c&&l==8){bool direct=false;for(int j=0;j<i;j++)if(E[j]==E[i]&&L[j]==1)direct=true;if(!direct)continue;}if(i&&E[i]==E[i-1]&&L[i-1]+l<6)continue;L[i]=l;weights(i+1);}
 }
 void check(){vector<int>d(b);for(auto[a,c]:E){d[a]++;d[c]++;}if(*min_element(d.begin(),d.end())<3)return;U reach=1;for(int j=0;j<b;j++)for(auto[a,c]:E)if(reach&(bit(a)|bit(c)))reach|=bit(a)|bit(c);if(pop(reach)!=b)return;
 // canonical core under vertex permutations
 vector<int> p(b);iota(p.begin(),p.end(),0);do{vector<pair<int,int>> T;for(auto[a,c]:E)T.emplace_back(min(p[a],p[c]),max(p[a],p[c]));sort(T.begin(),T.end());if(T<E)return;}while(next_permutation(p.begin(),p.end()));
 ++cores;L.resize(E.size());weights(0);
 }
 void gen(int i,int rem){if(!rem){check();return;}for(int j=i;j<(int)slots.size();j++){E.push_back(slots[j]);gen(j,rem-1);E.pop_back();}}
 void run(){gen(0,b+r-1);cerr<<"r="<<r<<" b="<<b<<" cores="<<cores<<" weighted="<<weighted<<" g6="<<g6<<" bip="<<bip<<" wvc="<<wvc<<" proper="<<proper<<"\n";}
};
int main(){for(int r=2;r<=3;r++)for(int b=1;b<=2*r-2;b++)Core(b,r).run();}
