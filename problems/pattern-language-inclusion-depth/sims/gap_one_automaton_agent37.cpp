#include <bits/stdc++.h>
using namespace std;using U=uint32_t;
vector<int> Q,P;int t,u,B,SHIFT,prevEnd;U M,MS;vector<U> allow0,allow1;vector<vector<int>> pBits;
struct Node{vector<U> s;int prev,qc,pc;};struct Edge{int dst;int8_t w;uint8_t q,p;};
vector<int> qb,pb;int qmax,pmax;
U step(U s,int prev,int q,int b){U a=s&M,p=s>>B&M,c=s>>(2*B)&M;U aq=b?allow1[q]:allow0[q],ap=b?allow1[prev]:allow0[prev];return (a&aq)|((q==2?a:0) << B)|(((c&ap)|p)<<(2*B));}
bool advance(const vector<U>&S,int prev,int q,int p,vector<U>&T){T.clear();for(U x:S){int pa=x>>SHIFT;U s=x&MS;if(p==2){for(int b=0;b<2;b++){U y=step(s,prev,q,b);if(!y)return false;T.push_back((U(pa)<<SHIFT)|y);}}else{int b=p<2?p:(pa>>(p-3))&1;U y=step(s,prev,q,b);if(!y)return false;T.push_back((U(pa)<<SHIFT)|y);}}sort(T.begin(),T.end());T.erase(unique(T.begin(),T.end()),T.end());return true;}
bool accepted(const vector<U>&S){for(U s:S)if(!((s&MS)>>(2*B)))return false;return true;}
string key(const Node&n){string s(3+4*n.s.size(),'\0');s[0]=char(n.prev);s[1]=char(n.qc);s[2]=char(n.pc);memcpy(s.data()+3,n.s.data(),4*n.s.size());return s;}
bool permit(int c,const vector<int>&R,const vector<int>&base,int j){return (c/base[j])%(R[j]+1)<R[j];}
int main(int argc,char**argv){if(argc<3){cerr<<"usage: q-multiplicities p-multiplicities (e.g. 22 2, '-' for none)\n";return 2;}for(char c:string(argv[1]))if(c>='2'&&c<='9')Q.push_back(c-'0');for(char c:string(argv[2]))if(c>='2'&&c<='9')P.push_back(c-'0');t=Q.size();u=P.size();assert(t<=3&&u<=3);B=1<<t;SHIFT=3*B;M=(1u<<B)-1;MS=(1u<<SHIFT)-1;prevEnd=3+t;int x=1;for(int z:Q){qb.push_back(x);x*=z+1;}qmax=x-1;x=1;for(int z:P){pb.push_back(x);x*=z+1;}pmax=x-1;assert(qmax<256&&pmax<256);
 allow0.assign(4+t,0);allow1=allow0;allow0[0]=allow1[1]=M;allow0[2]=allow1[2]=M;for(int j=0;j<t;j++)for(int a=0;a<B;a++)((a>>j&1)?allow1:allow0)[3+j]|=1u<<a;
 unordered_map<string,int> ids;vector<Node> ns;vector<vector<Edge>> ed;vector<vector<pair<int,int>>> ends;vector<U>T;long long E=0,A=0;int maxnodes=argc>3?atoi(argv[3]):3000000;
 auto get=[&](Node n){string k=key(n);auto it=ids.find(k);if(it!=ids.end())return it->second;int id=ns.size();if(id>=maxnodes){cerr<<"ABORT node limit "<<maxnodes<<'\n';exit(3);}ids.emplace(move(k),id);ns.push_back(move(n));ed.emplace_back();ends.emplace_back();return id;};vector<U> start;for(int a=0;a<(1<<u);a++)start.push_back((U(a)<<SHIFT)|M);get({start,prevEnd,0,0});
 for(size_t i=0;i<ns.size();i++){Node n=ns[i];for(int q=0;q<3+t;q++){if(q>=3&&!permit(n.qc,Q,qb,q-3))continue;int qc=n.qc+(q>=3?qb[q-3]:0);for(int p=0;p<3+u;p++){if(p>=3&&!permit(n.pc,P,pb,p-3))continue;int pc=n.pc+(p>=3?pb[p-3]:0);if(!advance(n.s,n.prev,q,p,T))continue;int j=get({T,q,qc,pc});ed[i].push_back({j,(int8_t)((p<2)-(q<2)),(uint8_t)q,(uint8_t)p});E++;}}
 if(n.qc==qmax)for(int p=0;p<3+u;p++){if(p>=3&&!permit(n.pc,P,pb,p-3))continue;int pc=n.pc+(p>=3?pb[p-3]:0);if(pc!=pmax)continue;if(advance(n.s,n.prev,prevEnd,p,T)&&accepted(T)){ends[i].push_back({p,p<2});A++;}}
 if(i%100000==99999)cerr<<"processed "<<i+1<<" reached "<<ns.size()<<" edges "<<E<<'\n';}
 cout<<"profiles "<<argv[1]<<' '<<argv[2]<<" states "<<ns.size()<<" edges "<<E<<" end transitions "<<A<<'\n';if(!A){cout<<"NO INCLUSION\n";return 0;}
 // Coaccessibility, then shortest paths. A negative cycle on a live state
 // would imply accepted words with arbitrarily negative terminal-count excess,
 // ruled out independently by assigning every p variable to the other bit.
 vector<vector<int>> rev(ns.size());for(int i=0;i<(int)ns.size();i++)for(auto e:ed[i])rev[e.dst].push_back(i);vector<char> live(ns.size());queue<int> qu;for(int i=0;i<(int)ns.size();i++)if(!ends[i].empty())live[i]=1,qu.push(i);while(!qu.empty()){int i=qu.front();qu.pop();for(int j:rev[i])if(!live[j])live[j]=1,qu.push(j);}int L=accumulate(live.begin(),live.end(),0);cout<<"live "<<L<<'\n';assert(live[0]);
 const int INF=100000000;vector<int>d(ns.size(),INF),pred(ns.size(),-1),pq(ns.size()),pp(ns.size());vector<char>inq(ns.size());d[0]=0;qu.push(0);inq[0]=1;while(!qu.empty()){int i=qu.front();qu.pop();inq[i]=0;for(auto e:ed[i])if(live[e.dst]&&d[e.dst]>d[i]+e.w){d[e.dst]=d[i]+e.w;pred[e.dst]=i;pq[e.dst]=e.q;pp[e.dst]=e.p;if(!inq[e.dst])inq[e.dst]=1,qu.push(e.dst);}}
 int best=INF,bi=-1,bp=-1;for(int i=0;i<(int)ns.size();i++)if(live[i]){assert(d[i]<INF);for(auto e:ed[i])if(live[e.dst])assert(d[e.dst]<=d[i]+e.w);for(auto [p,w]:ends[i])if(d[i]+w<best)best=d[i]+w,bi=i,bp=p;}assert(d[0]==0);cout<<"minimum terminal-count excess: "<<best<<'\n';string q,p;p+=char('0'+bp);for(int i=bi,ct=0;i!=0;i=pred[i]){assert(i>=0&&pred[i]>=0&&++ct<ns.size());q+=char('0'+pq[i]);p+=char('0'+pp[i]);}reverse(q.begin(),q.end());reverse(p.begin(),p.end());cout<<"attaining q="<<q<<" p="<<p<<'\n';int rq=accumulate(Q.begin(),Q.end(),0)-(int)Q.size(),rp=accumulate(P.begin(),P.end(),0)-(int)P.size();cout<<"violation threshold "<<rq-rp-1<<'\n';if(best<=rq-rp-1)cout<<"CANDIDATE\n";else cout<<"MONOTONICITY\n";
}
