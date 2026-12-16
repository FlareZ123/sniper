#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Graph { vector<vector<int>> adj; void add(int u,int v){adj[u].push_back(v);adj[v].push_back(u);} int node(){adj.emplace_back();return adj.size()-1;} int path(int u,int len){while(len--){int v=node();add(u,v);u=v;}return u;} };
struct Att {int site; vector<int> lens;}; // path [a]; Y [s,a,b]; 3 leaves [s,a,t,b,c]
struct Core {int p,q,d; vector<int> sites;vector<vector<int>> perms;Graph g;
 Core(int P,int Q,int D):p(P),q(Q),d(D){g.adj.resize(p+q+d-1);for(int i=0;i<p;i++)g.add(i,(i+1)%p);for(int i=0;i<q;i++)g.add(p+i,p+(i+1)%q);int v=0;for(int i=p+q;i<p+q+d-1;i++){g.add(v,i);v=i;}g.add(v,p);for(int i=0;i<(int)g.adj.size();i++)if(i!=0&&i!=p)sites.push_back(i);for(int swap=0;swap<=(p==q);swap++)for(int x=0;x<2;x++)for(int y=0;y<2;y++){vector<int> a(g.adj.size());for(int i=0;i<p;i++)a[i]=(swap?p:0)+(x?(p-i)%p:i);for(int i=0;i<q;i++)a[p+i]=(swap?0:p)+(y?(q-i)%q:i);for(int j=0;j<d-1;j++)a[p+q+j]=p+q+(swap?d-2-j:j);perms.push_back(a);}}
 vector<int> code(const vector<Att>& as, const vector<int>& perm){vector<vector<int>> tmp;for(auto &a:as){vector<int> z{perm[a.site],(int)a.lens.size()};for(int k:a.lens)z.push_back(k);tmp.push_back(z);}sort(tmp.begin(),tmp.end());vector<int> key{p,q,d};for(auto &z:tmp)key.insert(key.end(),z.begin(),z.end());return key;}
 bool canonical(const vector<Att>& a){auto key=code(a,perms[0]);for(size_t i=1;i<perms.size();i++)if(code(a,perms[i])<key)return false;return true;}
 Graph expand(const vector<Att>& as){Graph x=g;for(auto &a:as){auto &l=a.lens;if(l.size()==1)x.path(a.site,l[0]);else if(l.size()==3){int v=x.path(a.site,l[0]);x.path(v,l[1]);x.path(v,l[2]);}else if(l.size()==5){int v=x.path(a.site,l[0]);x.path(v,l[1]);int w=x.path(v,l[2]);x.path(w,l[3]);x.path(w,l[4]);}else abort();}return x;}
};
// Compute literal BFS, unique predecessor, count leaves; rows are packed bytes.
string deck(const Graph& g){int n=g.adj.size();vector<string> rows;int dist[256],ch[256],Q[256];assert(n<255);for(int r=0;r<n;r++){if(g.adj[r].size()!=2)continue;fill(dist,dist+n,-1);fill(ch,ch+n,0);dist[r]=0;int sz=1;Q[0]=r;for(int j=0;j<sz;j++){int u=Q[j];for(int v:g.adj[u]){if(dist[v]<0){dist[v]=dist[u]+1;ch[u]++;Q[sz++]=v;}}}assert(sz==n);string a;for(int v=0;v<n;v++)if(v!=r){int parents=0;for(int u:g.adj[v])parents+=dist[u]+1==dist[v];assert(parents==1);if(ch[v]==0)a+=(char)dist[v];}sort(a.begin(),a.end());rows.push_back(a);}sort(rows.begin(),rows.end());string key;for(auto&r:rows){key+=(char)r.size();key+=r;}return key;}
vector<Att> decode(const vector<int>&z){vector<Att>a;for(int i=3;i<(int)z.size();){int site=z[i++],len=z[i++];vector<int> l(z.begin()+i,z.begin()+i+len);i+=len;a.push_back({site,l});}return a;}
string deckcode(const vector<int>&z){Core c(z[0],z[1],z[2]);return deck(c.expand(decode(z)));}
void print(vector<int> z){for(int i:z)cout<<i<<' ';cout<<'\n';}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):23;int minn=argc>2?atoi(argv[2]):9;int collisions=0;for(int n=minn;n<=maxn;n++){unordered_map<U,vector<int>> seen;unsigned long long count=0;int matches=0;auto t0=chrono::steady_clock::now();for(int p=3;p<=n;p+=2)for(int q=p;p+q+3<=n;q+=2)for(int d=1;p+q+d-1+3<=n;d++){Core c(p,q,d);int budget=n-c.g.adj.size();auto use=[&](vector<Att> a){if(!c.canonical(a))return;auto z=c.code(a,c.perms[0]);auto key=deck(c.expand(a));U h=hash<string>{}(key);count++;auto it=seen.find(h);if(it==seen.end())seen.emplace(h,z);else if(it->second!=z){if(deckcode(it->second)==key){cout<<"COLLISION n="<<n<<"\n";print(it->second);print(z);cout.flush();matches++;++collisions;}else{cerr<<"HASH COLLISION!\n";abort();}}else{cerr<<"DUPLICATE\n";abort();}};
 int m=c.sites.size(); // 3 pendant paths
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++)for(int a=1;a<budget-1;a++)for(int b=1;a+b<budget;b++)use({{c.sites[i],{a}},{c.sites[j],{b}},{c.sites[k],{budget-a-b}}});
 // Y plus path
 for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(i!=j)for(int s=1;s+3<=budget;s++)for(int a=1;s+2*a+1<=budget;a++)for(int b=a;s+a+b<budget;b++)use({{c.sites[i],{s,a,b}},{c.sites[j],{budget-s-a-b}}});
 // single 3 leaf tree
 for(int i=0;i<m;i++)for(int s=1;s+4<=budget;s++)for(int a=1;s+a+3<=budget;a++)for(int t=1;s+a+t+2<=budget;t++)for(int b=1;s+a+t+2*b<=budget;b++)use({{c.sites[i],{s,a,t,b,budget-s-a-t-b}}});
 }cout<<"n="<<n<<" count="<<count<<" distinct="<<seen.size()<<" collisions="<<matches<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";cout.flush();}}
