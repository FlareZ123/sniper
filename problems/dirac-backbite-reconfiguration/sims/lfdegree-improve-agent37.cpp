#include <bits/stdc++.h>
using namespace std;
using E=pair<int,int>;
struct DSU{int p[64],d[64];DSU(){iota(p,p+64,0);fill(d,d+64,0);}int root(int x){while(x!=p[x])x=p[x];return x;}bool add(E e){auto [u,v]=e;if(d[u]>=2||d[v]>=2||root(u)==root(v))return false;d[u]++;d[v]++;p[root(u)]=root(v);return true;}};
int k, nv; vector<E> F; vector<int> degF,comp,pos; uint64_t checked=0,shapes=0,bad=0; vector<E> T;
bool valid(const vector<E>&e,uint64_t m){DSU d;for(int i=0;i<(int)e.size();i++)if(m>>i&1&&!d.add(e[i]))return false;return true;}
bool reachable(const vector<E>&U,uint64_t t){uint64_t s=(1ull<<k)-1;int common=__builtin_popcountll(s&t);unordered_set<uint64_t> A;vector<uint64_t> q{s};A.insert(s);uint64_t all=(1ull<<U.size())-1;for(size_t h=0;h<q.size();h++){uint64_t m=q[h];for(uint64_t aa=m;aa;aa&=aa-1){uint64_t x=aa&-aa;for(uint64_t bb=all^m;bb;bb&=bb-1){uint64_t y=bb&-bb,n=m^x^y;if(A.count(n)||!valid(U,n))continue;if(__builtin_popcountll(n&t)>common)return true;A.insert(n);q.push_back(n);}}}return false;}
uint64_t extProof=0,intProof=0;int delta,shapeIndex=0,shapeLo=0,shapeHi=1000000,commonLo=0,commonHi=1000000;
bool connect(const vector<E>&B,int C){vector<E> U=F;for(auto e:B)U.push_back(e);uint64_t t=C;for(int i=k;i<(int)U.size();i++)t|=1ull<<i;if(reachable(U,t))return true;bad++;
 // Check every possible type of edge incident to a vertex outside F support.
 vector<int> out(nv);int oc=0;for(int u=0;u<nv;u++){U.push_back({u,nv});out[u]=!reachable(U,t);U.pop_back();oc+=out[u];}
 if(nv<k+2&&oc<delta){U.push_back({nv,nv+1});bool bridge=reachable(U,t);U.pop_back();if(bridge){extProof++;return true;}}
 vector<int> order(nv);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return degF[a]<degF[b];});
 for(int u:order)if(!out[u]){int cap=0;for(int v=0;v<nv&&cap<delta;v++)if(v!=u){E e=minmax(u,v);if(find(U.begin(),U.end(),e)!=U.end()){cap++;continue;}U.push_back(e);cap+=!reachable(U,t);U.pop_back();}if(cap<delta){intProof++;return true;}}
 cerr<<"UNRESOLVED k="<<k<<" F";for(auto [u,v]:F)cerr<<" "<<u<<","<<v;cerr<<" C="<<C<<" missing";for(auto [u,v]:B)cerr<<" "<<u<<","<<v;cerr<<" extcap="<<oc<<endl;return false;}
void dfs(const vector<E>&cand,int i,int need,DSU d,vector<E>&B,int C){if(!need){checked++;if(!connect(B,C))exit(2);return;}if((int)cand.size()-i<need)return;for(int j=i;j<=(int)cand.size()-need;j++){DSU z=d;if(z.add(cand[j])){B.push_back(cand[j]);dfs(cand,j+1,need-1,z,B,C);B.pop_back();}}}
void shape(vector<int> lengths){int shapeId=shapeIndex++;if(shapeId<shapeLo||shapeId>=shapeHi)return;F.clear();comp.clear();pos.clear();nv=0;for(int c=0;c<(int)lengths.size();c++){int l=lengths[c];for(int j=0;j<=l;j++){comp.push_back(c);pos.push_back(j);if(j)F.push_back({nv-1,nv});nv++;}}degF.assign(nv,0);map<E,int> idx;for(int i=0;i<k;i++){auto [u,v]=F[i];degF[u]++;degF[v]++;idx[F[i]]=i;}uint64_t before=checked;shapes++;
for(int C=commonLo;C<min(commonHi,(1<<k)-1);C++){DSU d;for(int i=0;i<k;i++)if(C>>i&1)assert(d.add(F[i]));vector<E> cand;
 for(int u=0;u<nv;u++)for(int v=u+1;v<nv;v++){if(idx.count({u,v})||d.d[u]>=2||d.d[v]>=2)continue;if(degF[u]==2&&degF[v]==2){cand.push_back({u,v});continue;}if(degF[u]!=2&&degF[v]!=2)continue;if(comp[u]!=comp[v])continue;int z=degF[u]==2?u:v,w=u+v-z;int y=z+(pos[w]>pos[z]?1:-1);int id=idx.at(minmax(z,y));if(C>>id&1)cand.push_back({u,v});}
 int need=k-__builtin_popcount((unsigned)C);vector<E>B;dfs(cand,0,need,d,B,C);
}
 cerr<<"shape "<<shapeId<<":";for(int l:lengths)cerr<<" "<<l;cerr<<" blocked="<<checked-before<<" total="<<checked<<endl;
}
void parts(int rem,int lo,vector<int>&a){if(!rem){shape(a);return;}for(int l=lo;l<=rem;l++){a.push_back(l);parts(rem-l,l,a);a.pop_back();}}
int main(int argc,char**argv){k=atoi(argv[1]);delta=argc>2?atoi(argv[2]):(k+2)/2;assert(k<16);if(argc>3)shapeLo=atoi(argv[3]);if(argc>4)shapeHi=atoi(argv[4]);if(argc>5)commonLo=atoi(argv[5]);if(argc>6)commonHi=atoi(argv[6]);vector<int>a;parts(k,1,a);cout<<"PASS k="<<k<<" shapes="<<shapes<<" blocked="<<checked<<" bad="<<bad<<" external="<<extProof<<" internal="<<intProof<<" delta="<<delta<<endl;}
