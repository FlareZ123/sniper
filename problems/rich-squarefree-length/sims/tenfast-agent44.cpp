#include "faststate-agent44.hpp"
#include "prefix-table-agent44.hpp"
#include <iostream>
#include <unordered_map>
#include <limits>
#include <cstdlib>
using namespace std;
constexpr int M=8,N=10,INF=100000000;
int best=1259,outer_depth=16,outer_bucket=0,outer_buckets=128,inner_depth=24,inner_bucket=0,inner_buckets=1;
uint64_t total_nodes=0,total_cores=0,short_prune=0,rev_prune=0,rank_pass=0,table_pass=0,skip=0,potential=0,indnodes=0,lefttried=0,joined=0,righttried=0;
string rev(string s){reverse(s.begin(),s.end());return s;}
bool reversal_rep(const string&s){int a[ALPH];fill(begin(a),end(a),-1);int k=0,L=s.size();for(int i=0;i<L;++i){int c=s[L-1-i]-'0';if(a[c]<0)a[c]=k++;char d='0'+a[c];if(d!=s[i])return s[i]<d;}return true;}
struct Node{int len,maxlen,match,added;bool terminal;int child[N];Node(int l,int q,int p,bool t):len(l),maxlen(t?l:-1),match(q),added(p),terminal(t){fill(begin(child),end(child),-1);}};
struct Tree{vector<Node> v;char banned,marker;string expected;int prefixlen;const int*profile;const int*need;int last_allowed=-1;unordered_map<string,int>& pal;
 Tree(char b,char c,const string&e,int len,const int*p,const int*nd,unordered_map<string,int>&mp):banned(b),marker(c),expected(e),prefixlen(len),profile(p),need(nd),pal(mp){for(int i=0;i<=M;++i)if(need[i]<INF)last_allowed=i;}
 int rank(int q)const{return upper_bound(profile+1,profile+M+1,q)-profile-1;}
 int build(RichState&s,int match=0,int added=-1){++indnodes;int len=s.s.size()-prefixlen,k=rank(match);if(k>last_allowed||(len>match&&need[k]>=INF))return -1;bool terminal=len>=need[k];int id=v.size();v.emplace_back(len,match,added,terminal);
  for(char c='0';c<'0'+N;++c)if(c!=banned){int q=match;if(match==len&&len<(int)expected.size()&&c==expected[len])++q;if(q==(int)expected.size())continue;int kr=rank(q);if(kr>last_allowed||(q<len+1&&need[kr]>=INF))continue;
   if(s.append(c)){int l=s.nodes.back().len,start=s.s.size()-l,p=-1;if(start>s.positions[marker-'0'].back()){string u=s.s.substr(start);auto it=pal.find(u);if(it==pal.end())it=pal.emplace(u,pal.size()).first;p=it->second;}
    int t=build(s,q,p);if(t>=0){v[id].child[c-'0']=t;v[id].maxlen=max(v[id].maxlen,v[t].maxlen);}s.pop();}}
  return v[id].maxlen>=0?id:-1;
 }
};
void rjoin(string&z,int id,const Tree&R,const vector<unsigned char>&seen,int xlen,int xmatch,const string&xrev,const string&core,int L){++righttried;auto &u=R.v[id];if(u.match+xmatch>=L||(u.added>=0&&seen[u.added]))return;
 int total=core.size()+xlen+u.len;if(u.terminal&&total>best){string w=rev(xrev)+core+z;RichState check;check.init(w);cout<<"NEW "<<total<<" "<<w<<"\n";exit(0);}
 for(int c=0;c<N;++c){int j=u.child[c];if(j<0||R.v[j].maxlen+xlen+(int)core.size()<=best)continue;z.push_back('0'+c);rjoin(z,j,R,seen,xlen,xmatch,xrev,core,L);z.pop_back();}}
void ljoin(string&x,int id,const Tree&L,const Tree&R,const string&core,int len,vector<unsigned char>&seen){++lefttried;auto &u=L.v[id];if(u.maxlen+R.v[0].maxlen+(int)core.size()<=best)return;
 if(u.added>=0){assert(!seen[u.added]);seen[u.added]=1;}
 if(u.terminal&&u.len+R.v[0].maxlen+(int)core.size()>best){++joined;string z;rjoin(z,0,R,seen,u.len,u.match,x,core,len);}
 for(int c=0;c<N;++c){int j=u.child[c];if(j<0||L.v[j].maxlen+R.v[0].maxlen+(int)core.size()<=best)continue;x.push_back('0'+c);ljoin(x,j,L,R,core,len,seen);x.pop_back();}
 if(u.added>=0)seen[u.added]=0;
}
void exact(const string&y,const int*a,const int*b,const int*au,const int*bu){int L=y.size(),clen=3*L+4;int needR[M+1],needL[M+1];fill(begin(needR),end(needR),INF);fill(begin(needL),end(needL),INF);
 for(int j=0;j<=M;++j)if(bu[j]>=0){int mx=-INF;for(int i=0;i<=M;++i)if(au[i]>=0&&a[i]+b[j]<L)mx=max(mx,au[i]);if(mx>=0){int need=max(0,best-clen-mx+1);if(need<=bu[j])needR[j]=need;}}
 string A(1,'8'),B(1,'9'),ry=rev(y),C=A+y+B+ry+A+y+B;unordered_map<string,int>pal;
 Tree R('8','9',ry,L+1,b,needR,pal);RichState rs;rs.init(y+B,false);if(R.build(rs)<0){++skip;return;}
 vector<int> rmax(L,-INF);for(auto& u:R.v)if(u.terminal)rmax[u.match]=max(rmax[u.match],u.len);for(int j=1;j<L;++j)rmax[j]=max(rmax[j],rmax[j-1]);
 for(int i=0;i<=M;++i)if(au[i]>=0&&a[i]<L&&rmax[L-1-a[i]]>=0){int need=max(0,best-clen-rmax[L-1-a[i]]+1);if(need<=au[i])needL[i]=need;}
 Tree T('9','8',y,L+1,a,needL,pal);RichState ls;ls.init(ry+A,false);if(T.build(ls)<0){++skip;return;}
 ++potential;vector<unsigned char>seen(pal.size());string x;ljoin(x,0,T,R,C,L,seen);
}
void check(RichState&s){++total_cores;int L=s.s.size();if(4*L+2*rr[M]+3<=best){++short_prune;return;}if(!reversal_rep(s.s)){++rev_prune;return;}
 int a[M+1]={},b[M+1]={};for(int c=0;c<M;++c){a[c+1]=s.positions[c].front()+1;b[c+1]=L-s.positions[c].back();}sort(b+1,b+M+1);
 int j=M;bool pass=false;for(int i=0;i<=M;++i){while(j>=0&&a[i]+b[j]>=L)--j;if(j<0)break;if(3*L+4+rr[i]+a[i]+rr[j]+b[j]>best){pass=true;break;}}if(!pass)return;++rank_pass;
 bool al[M+1]={},bl[M+1]={};int au[M+1],bu[M+1];fill(begin(au),end(au),-1);fill(begin(bu),end(bu),-1);
 for(int i=0;i<=M;++i)for(int j=0;j<=M;++j)if(a[i]+b[j]<L&&3*L+4+rr[i]+a[i]+rr[j]+b[j]>best)al[i]=bl[j]=true;
 if(al[0])au[0]=0;if(bl[0])bu[0]=0;
 for(int i=1;i<=M;++i){if(al[i])au[i]=completion_bound(s.s,i,a[i],0);if(bl[i])bu[i]=completion_bound(s.s,i,b[i],1);}
 pass=false;for(int i=0;i<=M;++i)if(au[i]>=0)for(int j=0;j<=M;++j)if(bu[j]>=0&&a[i]+b[j]<L&&3*L+4+au[i]+bu[j]>best)pass=true;
 if(!pass)return;++table_pass;exact(s.s,a,b,au,bu);
}
void all(RichState&s,int k,uint64_t hash){int len=s.s.size();if(len==outer_depth&&mix(hash)%outer_buckets!=(unsigned)outer_bucket)return;if(len==inner_depth&&mix(hash)%inner_buckets!=(unsigned)inner_bucket)return;++total_nodes;if(k==M&&(len>=outer_depth||outer_bucket==0)&&(len>=inner_depth||inner_bucket==0))check(s);for(int c=0;c<min(k+1,M);++c)if(s.append('0'+c)){all(s,max(k,c+1),hstep(hash,c));s.pop();}}
int main(int argc,char**argv){if(argc>=3){outer_bucket=stoi(argv[1]);outer_buckets=stoi(argv[2]);}if(argc>=5){inner_bucket=stoi(argv[3]);inner_buckets=stoi(argv[4]);}assert(outer_bucket>=0&&outer_bucket<outer_buckets&&inner_bucket>=0&&inner_bucket<inner_buckets);load_tables();RichState s;all(s,0,H0);cout<<"bucket "<<outer_bucket<<" of "<<outer_buckets<<" sub "<<inner_bucket<<" of "<<inner_buckets<<" cores "<<total_cores<<" short "<<short_prune<<" rev "<<rev_prune<<" rankpass "<<rank_pass<<" tablepass "<<table_pass<<" skipped "<<skip<<" potential "<<potential<<" indnodes "<<indnodes<<" lefttried "<<lefttried<<" joined "<<joined<<" righttried "<<righttried<<" best "<<best<<"\n";}
