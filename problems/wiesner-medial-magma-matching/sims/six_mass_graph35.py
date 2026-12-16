from pathlib import Path
import sys
s=Path(sys.argv[1]).read_text()
s=s.replace('#include <numeric>','#include <numeric>\n#include <unordered_map>')
s=s.replace('vector<H> hist;int W;', 'vector<H> hist;vector<Bits> globalAdj;int W;')
s=s.replace(' cerr<<"PREP hist "<<hist.size()<<" words "<<W<<"\\n";', ''' globalAdj.assign(hist.size(),Bits(W));for(int i=0;i<(int)hist.size();i++)for(int j=0;j<i;j++){int o=ov(hist[i],hist[j]);if(o>=1&&o<=9){setbit(globalAdj[i],j);setbit(globalAdj[j],i);}}
 cerr<<"PREP hist "<<hist.size()<<" words "<<W<<"\\n";''')
pos=s.index('int check(){')
s=s[:pos]+r'''struct VecHash{size_t operator()(const vector<int>&v)const{U h=1469598103934665603ULL;for(int x:v){h^=U(x);h*=1099511628211ULL;}return h;}};
unordered_map<vector<int>,array<int,7>,VecHash> cache;uint64_t cachehit=0,rootex=0;
int sw(int x,int k){return k==7?min(2,x)+min(3,x)+min(6,x):min(k,x);}
struct SG{
 vector<int> x,ord,wt;vector<Bits>adj;int n,L;uint64_t nodes=0;bool limited=false;
 SG(const vector<int>&ids):n(ids.size()),L((n+63)/64){x.resize(n);ord.resize(n);wt.resize(n);adj.assign(n,Bits(L));vector<pair<int,U>> words;for(int j:ids){if(words.empty()||words.back().first!=(j>>6))words.push_back({j>>6,0});words.back().second|=1ULL<<(j&63);}vector<int>deg(n);for(int i=0;i<n;i++){x[i]=hist[ids[i]][0];int off=0;for(auto [w,m]:words){U v=_pext_u64(globalAdj[ids[i]][w],m);int k=__builtin_popcountll(m);deg[i]+=__builtin_popcountll(v);adj[i][off>>6]|=v<<(off&63);if((off&63)+k>64)adj[i][(off>>6)+1]|=v>>(64-(off&63));off+=k;}}iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){if(deg[i]!=deg[j])return deg[i]>deg[j];return i<j;});}
 Bits initial()const{Bits p(L,~0ULL);if(n&63)p.back()=(1ULL<<(n&63))-1;return p;}
 bool has(const Bits&p,int i){return (p[i>>6]>>(i&63))&1;}
 array<int,7> rootbound(){array<int,7>b{};auto rem=initial();while(nonempty(rem)){auto avail=rem;int m=0;for(int i:ord)if(has(avail,i)){m=max(m,x[i]);clearbit(rem,i);clearbit(avail,i);for(int w=0;w<L;w++)avail[w]&=~adj[i][w];}for(int k=1;k<=7;k++)b[k-1]+=sw(m,k);}return b;}
 bool dfs(Bits p,int target){if(target<=0)return true;if(lim&&nodes>=lim){limited=true;return true;}nodes++;vector<int>vs,bd;auto rem=p;int base=0;while(nonempty(rem)){auto avail=rem;int m=0;for(int i:ord)if(has(avail,i)){m=max(m,wt[i]);vs.push_back(i);bd.push_back(base+m);clearbit(rem,i);clearbit(avail,i);for(int w=0;w<L;w++)avail[w]&=~adj[i][w];}base+=m;}for(int k=(int)vs.size()-1;k>=0;k--){if(bd[k]<target)return false;int i=vs[k];clearbit(p,i);auto q=p;for(int w=0;w<L;w++)q[w]&=adj[i][w];if(dfs(move(q),target-wt[i]))return true;}return false;}
 int run(int k,int target){nodes=0;limited=false;for(int i=0;i<n;i++)wt[i]=sw(x[i],k);bool yes=dfs(initial(),target);return limited?2:yes?1:0;}
};
int starcheck(const vector<int>&ids,const array<int,7>&dem){array<int,7>ub;ub.fill(INF);auto it=cache.find(ids);if(it!=cache.end()){ub=it->second;for(int k=0;k<7;k++)if(ub[k]<dem[k]){cachehit++;return 2;}}
 int cnt[10]={};for(int i:ids)cnt[hist[i][0]]++;for(int k=1;k<=7;k++){int s=0;for(int j=1;j<=9;j++)s+=cnt[j]*sw(j,k);if(s<dem[k-1])return 0;}
 SG gr(ids);auto rb=gr.rootbound();for(int k=0;k<7;k++)ub[k]=min(ub[k],rb[k]);auto save=[&](){if(cache.size()>=100000)cache.clear();cache[ids]=ub;};for(int k=0;k<7;k++)if(ub[k]<dem[k]){rootex++;save();return 2;}
 vector<int>ks={1,2,3,4,5,6,7};sort(ks.begin(),ks.end(),[&](int a,int b){int l=ub[a-1]-dem[a-1],r=ub[b-1]-dem[b-1];return l!=r?l<r:a>b;});for(int k:ks){int q=gr.run(k,dem[k-1]);gnodes+=gr.nodes;if(q==0){ub[k-1]=min(ub[k-1],dem[k-1]-1);save();return 2;}}save();return -1;}
''' +s[pos:]
start=s.index('vector<H>a;int weight=0;',s.index('int check(){'))
end=s.index(' int req[64]',start)
s=s[:start]+r'''vector<int>ids;array<int,7>dem{};array<int,6>qq{};for(int b=0;b<6;b++)qq[b]=b==0?h[0]:G[b][0];sort(qq.rbegin(),qq.rend());for(int k=0;k<6;k++)dem[k]=qq[k]+(k?dem[k-1]:0);dem[6]=dem[1]+dem[2]+dem[5];
 for(int w=0;w<W;w++){U q=starMask[st][w];for(int b=0;b<6&&q;b++)q&=masks[b][codes[b]][w];while(q){int i=64*w+__builtin_ctzll(q);q&=q-1;ids.push_back(i);}}
 int sr=starcheck(ids,dem);if(sr>=0)return sr;
''' +s[end:]
s=s.replace('<<" graphnodes="<<gnodes<<"\\n";for(int i=0;i<7;i++)', '<<" graphnodes="<<gnodes<<" cachehit="<<cachehit<<" rootex="<<rootex<<"\\n";for(int i=0;i<7;i++)')
Path(sys.argv[2]).write_text(s)
