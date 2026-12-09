#include <algorithm>
#include <array>
#include <cassert>
#include <deque>
#include <fstream>
#include <iostream>
#include <queue>
#include <set>
#include <vector>
using namespace std;
constexpr int K=9,S=30,P3=S*S*S;
int cap[9][9][3];
int num=9,den=7;
struct Node{array<int,S> go;int fail=0,last=0,depth=0;bool bad=false;Node(){go.fill(-1);}};
vector<Node> trie;
int add(int u,int x){int v=trie[u].go[x];if(v>=0)return v;v=trie.size();trie.emplace_back();trie[v].last=(trie[u].last%P3)*S+x;trie[v].depth=trie[u].depth+1;return trie[u].go[x]=v;}
void caps(){for(int m=0;m<K;m++)for(int n=0;n<K;n++)for(int z=0;z<3;z++){
 auto rec=[&](auto&&self,int i,int rem,int miss,int pool,int total)->void{if(i==m){cap[m][n][z]=max(cap[m][n][z],total+pool);return;}for(int b=0;b<=rem;b++){if(z==2){self(self,i+1,rem-b,0,pool+b+1,total+pool);continue;}for(int u=0;u<=miss;u++){int h=min(b,pool+u);self(self,i+1,rem-b,miss-u,pool+h+1+(b-h)/3,total+pool);}}};rec(rec,0,n,z,0,0);
}}
int lower(int x){return x%3<2?x/3+1-x%3:0;}
bool allowed(int st,int x){int a=st/P3,b=(st/(S*S))%S,c=st/S%S,d=st%S;int A=a/3,B=b/3,C=c/3,D=d/3,E=x/3,ew=lower(x),dw=lower(d);bool g=x%3==0,dg=d%3==0,cg=c%3==0;
 if(x==2)return false;
 if(ew>0&&C==0)return false;
 if(C<K&&D<K&&ew>cap[C][D][x%3])return false;
 if(ew>=2&&C==1&&B==0)return false;
 if(g&&C==1&&D<min(3*E,K))return false;
 if(ew>0&&D==0&&C<min(ew,K))return false;
 if(ew>=2&&C==1&&dw>=2&&B==1&&cg&&A==1)return false;
 if(g&&E>=1&&C==1&&dg&&B<2)return false;
 if(ew>=3&&C==1&&B==1&&A==0)return false;
 if(g&&E>=2&&C==2&&D<=2&&(E!=2||D==0||B==0))return false;
 if(g&&E>=2&&A==2&&B==2&&C==2&&D==2&&cg&&dg)return false;
 if(g&&E==1&&C==1&&D==3&&dw>=2){int m=dw-1;if(B<m||(A<K&&B<K&&B+2*A<3*m-2))return false;}
 return true;
}
int wt(int st,int x){int A=st/P3/3,B=st/(S*S)%S/3,C=st/S%S/3,D=st%S/3,E=x/3,z=x%3;int w=E+1-z;if(z){if(!C)w=0;if(C<K&&D<K)w=min(w,cap[C][D][z]);if(C==1&&B==0)w=min(w,1);if(!D&&C<K)w=min(w,C);if(C==1&&B==1&&!A)w=min(w,2);}int credit=z==0&&C==1&&D==K?max(0,3*E-K):0;return den*w-num*E-(num-den)*credit;}
void insert(const string& s,int i,int u){if(i==(int)s.size()){trie[u].bad=true;return;}int x=isdigit(s[i])?s[i]-'0':s[i]-'a'+10;for(int z=0;z<=min(x%3,x/3+1);z++)insert(s,i+1,add(u,3*(x/3)+z));}
int main(int argc,char**argv){if(argc<4)return 2;num=atoi(argv[2]);den=atoi(argv[3]);caps();set<string>pats;ifstream f(argv[1]);string s;while(f>>s)pats.insert(s);trie.emplace_back();for(size_t u=0;u<trie.size()&&trie[u].depth<4;u++)for(int x=0;x<S;x++)add(u,x);for(const auto&p:pats)insert(p,0,0);queue<int>q;for(int x=0;x<S;x++){int v=trie[0].go[x];trie[v].fail=0;q.push(v);}while(!q.empty()){int u=q.front();q.pop();int f=trie[u].fail;trie[u].bad|=trie[f].bad;for(int x=0;x<S;x++){int v=trie[u].go[x];if(v<0)trie[u].go[x]=trie[f].go[x];else{trie[v].fail=trie[f].go[x];q.push(v);}}}
 vector<int> idx(trie.size(),-1),st,off{0},to;
 for(int u=0;u<(int)trie.size();u++)if(trie[u].depth==4&&!trie[u].bad){int l=trie[u].last;bool ok=true;for(int i=0;i<4;i++){ok&=l%S!=2;l/=S;}if(ok){idx[u]=st.size();st.push_back(u);}}
 for(size_t i=0;i<st.size();i++){int u=st[i];for(int x=0;x<S;x++)if(allowed(trie[u].last,x)){int v=trie[u].go[x];if(trie[v].bad)continue;if(idx[v]<0){idx[v]=st.size();st.push_back(v);}to.push_back(idx[v]);}off.push_back(to.size());}
 int N=st.size();cout<<"N="<<N<<" M="<<to.size()<<" patterns="<<pats.size()<<endl;vector<int> h(N,0),pred(N,-1),len(N,0);vector<char> in(N,1);deque<int> work;for(int u=0;u<N;u++)work.push_back(u);long long changes=0;int last=-1;
 while(!work.empty()&&last<0){int u=work.front();work.pop_front();in[u]=0;for(int i=off[u];i<off[u+1];i++){int v=to[i],w=wt(trie[st[u]].last,trie[st[v]].last%S);if(h[v]<h[u]+w){h[v]=h[u]+w;pred[v]=u;len[v]=len[u]+1;++changes;if(len[v]>=N){last=v;break;}if(changes%8192==0){int x=v,y=v;while(x>=0&&y>=0&&pred[y]>=0){x=pred[x];y=pred[pred[y]];if(x>=0&&x==y){last=v;break;}}if(last>=0)break;}if(!in[v]){in[v]=1;if(!work.empty()&&h[v]>h[work.front()])work.push_front(v);else work.push_back(v);}}}}
 if(last>=0){int v=last;for(int i=0;i<N&&v>=0;i++)v=pred[v];if(v<0){cerr<<"cycle not reconstructed\n";return 3;}vector<int>cyc;int u=v;do{cyc.push_back(u);u=pred[u];}while(u>=0&&u!=v&&cyc.size()<=N);reverse(cyc.begin(),cyc.end());long long w=0;cout<<"cycle ";for(int j:cyc){int x=trie[st[j]].last%S;cout<<"0123456789abcdefghijklmnopqrstuvwxyz"[x];w+=wt(trie[st[pred[j]]].last,x);}cout<<" weight "<<w<<endl;return 1;}
 for(int u=0;u<N;u++)for(int i=off[u];i<off[u+1];i++){int v=to[i];if(h[v]<h[u]+wt(trie[st[u]].last,trie[st[v]].last%S))return 4;}cout<<"PASS maxh="<<*max_element(h.begin(),h.end())<<" changes="<<changes<<endl;
}
