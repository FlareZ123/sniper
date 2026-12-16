#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
const int N=18, L=6;
U adj[N]={21986,76613,176778,52436,200488,258065,244619,244557,259283,195798,260889,194266,94181,90086,245545,217068,194034,118772};
int pop(U x){return __builtin_popcount(x);} int first(U x){return __builtin_ctz(x);} 
vector<U> components(U S){vector<U> cs;while(S){U seen=S&-S,queue=seen;while(queue){int i=first(queue);queue&=queue-1;U z=adj[i]&S&~seen;seen|=z;queue|=z;}cs.push_back(seen);S&=~seen;}return cs;}
int edges(U S){int e=0;for(U T=S;T;T&=T-1)e+=pop(adj[first(T)]&S);return e/2;}
struct Forest{U S; vector<U> c;};
vector<Forest> forests(int k){vector<Forest> fs;for(U S=1;S<(1u<<N);S++)if(pop(S)==k){auto c=components(S);if(edges(S)==k-(int)c.size())fs.push_back({S,c});}return fs;}
bool tree2(U p,U q,int e,const Forest &f){U a=p&f.S,b=q&f.S;if(pop(a)+pop(b)+e!=(int)f.c.size()+1)return false;if(!e&&(!a||!b))return false;bool shared=e;for(U c:f.c){if(!((a|b)&c))return false;shared|=(a&c)&&(b&c);}return shared;}
U targets(U W,U p,bool extra){U out=0;U full=(1u<<(N+extra))-1;U left=W;while(left){U c=left&-left,Q=c;while(Q){int i=first(Q);Q&=Q-1;U a=i==N?p:(adj[i]|(extra&&((p>>i)&1)?1u<<N:0));U b=a&W&~c;c|=b;Q|=b;}left&=~c;for(U B=full&~W;B;B&=B-1){int i=first(B);U a=i==N?p:(adj[i]|(extra&&((p>>i)&1)?1u<<N:0));U z=a&c;if(pop(z)==1)out|=z;}}return out;}
bool connected(U W,U p,bool extra){U c=W&-W,Q=c;while(Q){int i=first(Q);Q&=Q-1;U a=i==N?p:(adj[i]|(extra&&((p>>i)&1)?1u<<N:0));U b=a&W&~c;c|=b;Q|=b;}return c==W;}
bool clears(U W,U p,bool extra){while(W){U z=targets(W,p,extra);if(!z)return false;W&=~z;}return true;}
int main(){for(int i=0;i<N;i++){assert(!(adj[i]>>i&1));for(int j=0;j<N;j++)assert(((adj[i]>>j)&1)==((adj[j]>>i)&1));}
 auto f5=forests(5),f4=forests(4);vector<U> rows;for(U p=0;p<(1u<<N);p++){bool ok=true;for(auto &f:f5){if(pop(p&f.S)!=(int)f.c.size())continue;bool tree=true;for(U c:f.c)tree&=pop(p&c)==1;if(tree){ok=false;break;}}if(ok)rows.push_back(p);}cerr<<"allowed "<<rows.size()<<"\n";
 vector<vector<int>> edge(rows.size(),vector<int>(rows.size(),3));for(int i=0;i<(int)rows.size();i++)for(int j=i;j<(int)rows.size();j++){int m=3;for(auto &f:f4){for(int e=0;e<=1;e++)if((m>>e&1)&&tree2(rows[i],rows[j],e,f))m&=~(1<<e);if(!m)break;}edge[i][j]=edge[j][i]=m;}
 vector<int> keep;for(int i=0;i<(int)rows.size();i++){U p=rows[i];if(!p)continue;bool clone=false;for(int v=0;v<N;v++)if(p==(adj[v]|1u<<v)){clone=true;for(int j=0;j<(int)rows.size();j++)assert(edge[i][j]==(1<<((rows[j]>>v)&1)));break;}if(!clone)keep.push_back(i);}
 assert(rows[0]==0);for(int i:keep)assert(!(edge[0][i]&2));int M=keep.size();vector<U> ps;vector<vector<int>> E(M,vector<int>(M));for(int i=0;i<M;i++){ps.push_back(rows[keep[i]]);for(int j=0;j<M;j++)E[i][j]=edge[keep[i]][keep[j]];}
 cerr<<"kept "<<M<<"\n";vector<bool> required(M);set<vector<int>> core_clauses;for(U W=1;W<(1u<<N);W++){if(!connected(W,0,false))continue;U z=targets(W,0,false);if(z==W||!z||!clears(W&~z,0,false))continue;for(U missing=W&~z;missing;missing&=missing-1){U bit=missing&-missing;vector<int> c;for(int i=0;i<M;i++)if((ps[i]&W)==bit)c.push_back(i);assert(!c.empty());core_clauses.insert(c);}}
 for(auto&c:core_clauses)if(c.size()==1)required[c[0]]=true;cerr<<"core clauses "<<core_clauses.size()<<" required "<<count(required.begin(),required.end(),true)<<"\n";
 vector<vector<vector<int>>> im(M);size_t tot=0;vector<U> small;for(U S=1;S<(1u<<N);S++)if(pop(S)<=5)small.push_back(S);for(int i=0;i<M;i++){set<vector<int>> tmp;U p=ps[i];for(U S:small){if(!(p&S))continue;U W=S|(1u<<N);if(!connected(W,p,true))continue;U z=targets(W,p,true);if(z==W||!z||!clears(W&~z,p,true))continue;for(U missing=W&~z;missing;missing&=missing-1){U bit=missing&-missing;int e=bit==(1u<<N);U target=e?0:bit;vector<int> c;for(int j=0;j<M;j++)if((ps[j]&S)==target&&(E[i][j]>>e&1))c.push_back(j);tmp.insert(c);}}im[i].assign(tmp.begin(),tmp.end());tot+=tmp.size();}
 cerr<<"one-row clauses "<<tot<<"\n";vector<bool> active(M,true);for(bool change=true;change;){change=false;for(int i=0;i<M;i++)if(active[i]){bool dead=false;for(int j=0;j<M;j++)if(required[j]&&i!=j&&!E[i][j])dead=true;for(auto&c:im[i])if(none_of(c.begin(),c.end(),[&](int j){return active[j];}))dead=true;if(dead){assert(!required[i]);active[i]=false;change=true;}}
 auto mark=[&](const vector<int>&c){int last=-1,k=0;for(int j:c)if(active[j]){last=j;k++;}assert(k);if(k==1&&!required[last])required[last]=true,change=true;};for(auto&c:core_clauses)mark(c);for(int i=0;i<M;i++)if(required[i])for(auto&c:im[i])mark(c);cerr<<"required "<<count(required.begin(),required.end(),true)<<" active "<<count(active.begin(),active.end(),true)<<"\n";}
 int stats[4]={};vector<int> req;for(int i=0;i<M;i++)if(required[i])req.push_back(i);for(int i=0;i<(int)req.size();i++)for(int j=i+1;j<(int)req.size();j++)stats[E[req[i]][req[j]]]++;cerr<<"mandatory pair masks "<<stats[0]<<" "<<stats[1]<<" "<<stats[2]<<" "<<stats[3]<<"\n";
 ofstream out("types.txt");out<<M<<" "<<req.size()<<"\n";for(int i=0;i<M;i++)out<<ps[i]<<" "<<required[i]<<" "<<active[i]<<"\n";for(int i=0;i<M;i++){for(int j=0;j<M;j++)out<<E[i][j];out<<"\n";}
}
