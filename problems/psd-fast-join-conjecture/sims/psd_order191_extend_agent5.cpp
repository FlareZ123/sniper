#include <bits/stdc++.h>
using namespace std; using U=uint32_t; const int M=259;
const U original[18]={21986,76613,176778,52436,200488,258065,244619,244557,259283,195798,260889,194266,94181,90086,245545,217068,194034,118772};
int N; U FULL; vector<U> adj; int E[M][M]; U p[M]; bool req[M],active[M];
vector<int> chosen; int pattern;
int pop(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
int ebit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
struct Type {U a;int i;};
struct Forest{U S; vector<U> c;};
U component(U W,const vector<U>&A){U seen=W&-W,Q=seen;while(Q){int v=first(Q);Q&=Q-1;U b=A[v]&W&~seen;seen|=b;Q|=b;}return seen;}
vector<U> components(U S,const vector<U>&A){vector<U> cs;while(S){U c=component(S,A);cs.push_back(c);S^=c;}return cs;}
vector<U> subset(int n,int k){vector<U> out;for(U s=(1u<<k)-1;s<(1u<<n);){out.push_back(s);U a=s&-s,b=s+a;s=b+(((s^b)/a)>>2);}return out;}
int edges(U S,const vector<U>&A){int e=0;for(U T=S;T;T&=T-1)e+=pop(A[first(T)]&S);return e/2;}
vector<Forest> forests(int k){vector<Forest> fs;for(U S:subset(N,k)){auto c=components(S,adj);if(edges(S,adj)==k-(int)c.size())fs.push_back({S,c});}return fs;}
bool tree2(U p,U q,int e,const Forest &f){U a=p&f.S,b=q&f.S;if(pop(a)+pop(b)+e!=(int)f.c.size()+1)return false;if(!e&&(!a||!b))return false;bool shared=e;for(U c:f.c){if(!((a|b)&c))return false;shared|=(a&c)&&(b&c);}return shared;}
U targets(U W,const vector<U>&A){U z=0,all=(1u<<A.size())-1;for(U T=W;T;){U C=component(T,A);T^=C;for(U B=all&~W;B;B&=B-1){U a=A[first(B)]&C;if(pop(a)==1)z|=a;}}return z;}
bool clears(U W,const vector<U>&A){while(W){U z=targets(W,A);if(!z)return false;W^=z;}return true;}
vector<U> extend(U p){vector<U>A=adj;for(int i=0;i<N;i++)if(p>>i&1)A[i]|=1u<<N;A.push_back(p);return A;}
vector<U> white_scopes(const vector<U>&A,int maxk,int whitemode){ // candidate connected W with initial private witness; optionally force last vertex white.
 int n=A.size();U full=(1u<<n)-1,last=1u<<(n-1);vector<U> out;for(int v=0;v<n;v++){if(whitemode==1&&v==n-1)continue;U B=full&~A[v]&~(1u<<v);if(whitemode==2)B&=~last;for(U T=B;;T=(T-1)&B){if(pop(T)<maxk){for(U Q=A[v];Q;Q&=Q-1){U W=T|(Q&-Q);if(whitemode==1&&!(W&last))continue;if(whitemode==2&&(W&last))continue;out.push_back(W);}}if(!T)break;}}
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;
}
int main(int argc,char**argv){if(argc<3){cerr<<"usage: ./extend pattern chosen indices... (pair bits ordered by increasing upper endpoint)\n";return 1;}pattern=atoi(argv[1]);for(int i=2;i<argc;i++)chosen.push_back(atoi(argv[i]));int h=chosen.size();assert(h>=1&&h<=3);assert(set<int>(chosen.begin(),chosen.end()).size()==chosen.size());assert(pattern>=0&&pattern<(1<<(h*(h-1)/2)));N=18+h;FULL=(1u<<N)-1;
 ifstream in("pairtypes.txt");int m,r;in>>m>>r;assert(m==M);for(int i=0;i<M;i++)in>>p[i]>>req[i]>>active[i];for(int i=0;i<M;i++){string s;in>>s;for(int j=0;j<M;j++)E[i][j]=s[j]-'0';}
 adj.assign(original,original+18);adj.resize(N);for(int i=0;i<h;i++){assert(req[chosen[i]]);adj[18+i]=p[chosen[i]];for(int k=0;k<18;k++)if(p[chosen[i]]>>k&1)adj[k]|=1u<<(18+i);for(int j=0;j<i;j++){int e=pattern>>ebit(i,j)&1;if(!(E[chosen[i]][chosen[j]]>>e&1)){cerr<<"CONTRADICTION invalid core pair\n";return 0;}if(e)adj[18+i]|=1u<<(18+j),adj[18+j]|=1u<<(18+i);}}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(((adj[i]>>j)&1)==((adj[j]>>i)&1));for(U S:subset(N,6))if(edges(S,adj)==5&&component(S,adj)==S){cerr<<"CONTRADICTION core six-tree\n";return 0;}
 auto f5=forests(5),f4=forests(4);vector<Type> rows;int before=0;for(int i=0;i<M;i++)if(active[i])for(int t=0;t<(1<<h);t++){bool ok=true;for(int j=0;j<h;j++)if(!(E[i][chosen[j]]>>(t>>j&1)&1))ok=false;if(!ok)continue;before++;U a=p[i]|(U(t)<<18);for(auto&f:f5){if(pop(a&f.S)!=(int)f.c.size())continue;bool tree=true;for(U c:f.c)tree&=pop(a&c)==1;if(tree){ok=false;break;}}if(ok)rows.push_back({a,i});}
 int K=rows.size();cerr<<"core "<<N<<" pattern "<<pattern<<" before "<<before<<" allowed "<<K<<" forests "<<f5.size()<<","<<f4.size()<<"\n";
 vector<vector<uint8_t>> edge(K,vector<uint8_t>(K));for(int i=0;i<K;i++)for(int j=i;j<K;j++){int good=E[rows[i].i][rows[j].i];for(auto&f:f4){if(!good)break;for(int e=0;e<2;e++)if((good>>e&1)&&tree2(rows[i].a,rows[j].a,e,f))good&=~(1<<e);}edge[i][j]=edge[j][i]=good;}
 vector<bool> live(K,true),need(K);vector<vector<int>> groups(M);for(int i=0;i<K;i++){U a=rows[i].a;for(int k=0;k<N;k++)if(a==(adj[k]|(1u<<k))){bool clone=true;for(int j=0;j<K;j++)if(edge[i][j]&~(1<<(rows[j].a>>k&1)))clone=false;if(clone){live[i]=false;break;}}if(live[i])groups[rows[i].i].push_back(i);}
 // If the original type has already supplied a core vertex, it need not occur outside.
 vector<vector<int>> clauses;for(int i=0;i<M;i++)if(req[i]&&find(chosen.begin(),chosen.end(),i)==chosen.end())clauses.push_back(groups[i]);
 cerr<<"kept "<<count(live.begin(),live.end(),true)<<" mandatory projection clauses "<<clauses.size()<<"\n";
 auto makeclause=[&](U W,U bit,int i,bool extra,int e){vector<int> c;for(int j=0;j<K;j++)if(live[j]&&(rows[j].a&W)==bit&&(!extra||(edge[i][j]>>e&1)))c.push_back(j);return c;};
 auto check=white_scopes(adj,N,0);set<vector<int>> core_clauses;long chk=0;for(U W:check){if(component(W,adj)!=W)continue;U z=targets(W,adj);if(!z||z==W||!clears(W^z,adj))continue;chk++;for(U miss=W^z;miss;miss&=miss-1){auto c=makeclause(W,miss&-miss,0,false,0);if(c.empty()){cerr<<"CONTRADICTION core white "<<W<<" missing "<<(miss&-miss)<<"\n";return 0;}core_clauses.insert(move(c));}}
 for(auto&c:core_clauses)clauses.push_back(c);cerr<<"core checks "<<chk<<" clauses "<<core_clauses.size()<<"\n";
 vector<vector<vector<int>>> im(K);size_t tot=0;long cntwhite=0,cntblue=0;
 for(int i=0;i<K;i++)if(live[i]){auto A=extend(rows[i].a);set<vector<int>> tmp;for(int mode=1;mode<=2;mode++){auto ws=white_scopes(A,6,mode);for(U W:ws){if(component(W,A)!=W)continue;U z=targets(W,A);if(!z||z==W||!clears(W^z,A))continue;if(mode==1)cntwhite++;else cntblue++;for(U miss=W^z;miss;miss&=miss-1){U bit=miss&-miss;vector<int> c;if(mode==1)c=makeclause(W&FULL,bit&FULL,i,true,bit==(1u<<N));else{c=makeclause(W,bit,i,false,0);c.erase(remove_if(c.begin(),c.end(),[&](int j){return !edge[i][j];}),c.end());}tmp.insert(move(c));}}}im[i].assign(tmp.begin(),tmp.end());tot+=tmp.size();}
 cerr<<"one-row checks white="<<cntwhite<<" blue="<<cntblue<<" clauses="<<tot<<"\n";
 for(int round=1;;round++){int del=0,nreq=0;bool bad=false;auto mark=[&](const vector<int>&c){int last=-1,k=0;for(int j:c)if(live[j])last=j,k++;if(!k){bad=true;return;}if(k==1&&!need[last])need[last]=true,nreq++;};for(auto&c:clauses)mark(c);for(int i=0;i<K;i++)if(need[i])for(auto&c:im[i])mark(c);if(bad){cerr<<"CONTRADICTION witness clause empty round "<<round<<"\n";return 0;}for(int i=0;i<K;i++)if(live[i]){bool dead=false;for(int j=0;j<K;j++)if(need[j]&&i!=j&&!edge[i][j])dead=true;for(auto&c:im[i])if(none_of(c.begin(),c.end(),[&](int j){return live[j];}))dead=true;if(dead){if(need[i]){cerr<<"CONTRADICTION mandatory row "<<rows[i].a<<"\n";return 0;}live[i]=false;del++;}}cerr<<"round "<<round<<" required="<<count(need.begin(),need.end(),true)<<" active="<<count(live.begin(),live.end(),true)<<" newreq="<<nreq<<" deleted="<<del<<"\n";if(!del&&!nreq)break;}
 // At least one representative per originally mandatory projection; count mandatory refined types beyond that.
 int lb=N;for(int i=0;i<M;i++){int c=0;for(int j:groups[i])c+=need[j];if(req[i]&&find(chosen.begin(),chosen.end(),i)==chosen.end())c=max(c,1);lb+=c;}cerr<<"lower bound "<<lb<<"\n";
 ofstream aa("ext_allclauses.txt");for(auto&c:clauses){aa<<-1<<" ";for(int j:c)if(live[j])aa<<j<<" ";aa<<"\n";}for(int i=0;i<K;i++)if(live[i])for(auto&c:im[i]){aa<<i<<" ";for(int j:c)if(live[j])aa<<j<<" ";aa<<"\n";}ofstream cc("ext_clauses.txt");for(auto&c:clauses){for(int j:c)if(live[j])cc<<j<<" ";cc<<"\n";}for(int i=0;i<K;i++)if(need[i])for(auto&c:im[i]){for(int j:c)if(live[j])cc<<j<<" ";cc<<"\n";}ofstream out("extended.txt");out<<N<<" "<<K<<" "<<count(need.begin(),need.end(),true)<<"\n";for(U a:adj)out<<a<<" ";out<<"\n";for(int i=0;i<K;i++)out<<rows[i].a<<" "<<rows[i].i<<" "<<need[i]<<" "<<live[i]<<"\n";for(int i=0;i<K;i++){for(int j=0;j<K;j++)out<<int(edge[i][j]);out<<"\n";}
}
