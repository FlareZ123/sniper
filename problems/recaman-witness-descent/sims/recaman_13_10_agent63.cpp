#include <algorithm>
#include <cassert>
#include <deque>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
#include <queue>
#include <string>
#include <unordered_set>
#include <chrono>
using namespace std;
struct Sym { int d,g,z; };
struct Node { vector<int> go; int fail=0,last=0,depth=0,par=-1,letter=-1; bool bad=false; Node(int S):go(S,-1){} };
int K,S,P3,P4,num=13,den=10;
vector<Sym> sym;
vector<Node> trie;
int capacity[16][16][3];
// Upper bound for all witnessed endpoints across m completed dips and n returns
// q->r.  For z=0,1 bound the number of nonwitnessed q ascents; z=2 is unrestricted.
void init_capacity(){
  for(int m=0;m<K;++m)for(int n=0;n<K;++n)for(int z=0;z<3;++z){
    int best=0;
    auto dfs=[&](auto&& self,int stage,int rem,int miss,int pool,int total)->void{
      if(stage==m){best=max(best,total+pool);return;}
      for(int b=0;b<=rem;++b){
        if(z==2){self(self,stage+1,rem-b,0,pool+b+1,total+pool);continue;}
        for(int u=0;u<=miss;++u){int h=min(b,pool+u);int gain=h+1+(b-h)/3;
          self(self,stage+1,rem-b,miss-u,pool+gain,total+pool);
        }
      }
    };
    dfs(dfs,0,n,z,0,0);capacity[m][n][z]=best;
  }
}
int add(int u,int x) {
    if(trie[u].go[x]>=0)return trie[u].go[x];
    int v=trie.size(); trie.emplace_back(S);
    trie[v].depth=trie[u].depth+1;trie[v].last=(trie[u].last%P3)*S+x;trie[v].par=u;trie[v].letter=x;
    trie[u].go[x]=v;return v;
}
bool allowed(int st,int x){
    int a=st/(S*S*S), b=(st/(S*S))%S,c=(st/S)%S,d=st%S;
    auto A=sym[a],B=sym[b],C=sym[c],D=sym[d],E=sym[x];
    if(E.d==0&&E.z==2)return false;
    int ew=E.z<2?E.d+1-E.z:0, dw=D.z<2?D.d+1-D.z:0;
    if(ew>0 && C.d==0)return false;
    if(C.d<K&&D.d<K&&ew>capacity[C.d][D.d][E.z])return false;
    if(ew>=2 && C.d==1 && B.d==0)return false;
    if(E.g && C.d==1 && D.d<min(3*E.d,K))return false;
    if(ew>0 && D.d==0 && C.d<min(ew,K))return false;
    if(ew>=2&&C.d==1&&dw>=2&&B.d==1&&C.g&&A.d==1)return false;
    if(E.g&&E.d>=1&&C.d==1&&D.g&&B.d<2)return false;
    if(ew>=3&&C.d==1&&B.d==1&&A.d==0)return false;
    if(E.g&&E.d>=2&&C.d==2&&D.d<=2&&(E.d!=2||D.d==0||B.d==0))return false;
    if(E.g&&E.d>=2&&A.d==2&&B.d==2&&C.d==2&&D.d==2&&C.g&&D.g)return false;
    if(E.g&&E.d==1&&C.d==1&&D.d==3&&dw>=2){
        int m=dw-1;
        if(B.d<m||(A.d<K&&B.d<K&&B.d+2*A.d<3*m-2))return false;
    }
    return true;
}
long long projection_nodes=0;
// All omitted excursions at one boundary have total semilength m and
// absolute area A in [m,m^2], with A == m mod 2.
bool correction_possible(long long delta,int dist){
    if(delta==0)return true;
    if(delta<0)return false;
    long long coefficient=2LL*dist+1;
    for(long long m=1;m<=delta/coefficient;++m)
        if(((delta-m)&1)==0 && delta<=2LL*dist*m+m*m)return true;
    return false;
}
bool possible_up(const vector<int>& path,const vector<long long>& prefix,int q,int top){
    int t=(int)path.size()-1,r=q-1;
    bool low=false,high=false,below=false;
    for(int s=t-1;s>=0;--s){
        int a=path[s];low|=a==0;high|=a==top;below|=a<r;
        if(a!=r||!below)continue;
        long long area=prefix[t]-prefix[s]-1LL*r*(t-s);
        if(area==-1||(low&&high)||(low&&correction_possible(area+1,r))||(high&&correction_possible(-1-area,top-r)))return true;
    }
    return false;
}
// For one fixed target height, retain shared signed omitted-area variables.
// A real witness assignment satisfies every difference constraint below.
// Independent relaxation across target heights is safe.
static const long long INF=1LL<<50;
bool add_bound(vector<long long>& M,int n,int u,int v,long long c){
    if(M[v*n+u]<INF && M[v*n+u]+c<0)return false;
    if(M[u*n+v]<=c)return true;
    // Snapshot the incoming column and outgoing row (no dependence on update order).
    long long in[128],out[128];assert(n<=128);
    for(int i=0;i<n;++i){in[i]=M[i*n+u];out[i]=M[v*n+i];}
    for(int i=0;i<n;++i)if(in[i]<INF)for(int j=0;j<n;++j)if(out[j]<INF){
        long long val=in[i]+c+out[j];if(val<M[i*n+j])M[i*n+j]=val;
    }
    return true;
}
bool simultaneous_level(const vector<int>& path,const vector<long long>& prefix,int q,int top,int deficiency){
    if(deficiency>=2)return true;
    int r=q-1,T=path.size()-1;
    vector<int> times,starts,ends;
    for(int t=0;t<T;++t){
        if(path[t]==r){starts.push_back(times.size());times.push_back(t);}
        else if(path[t]==q&&path[t+1]==q+1){ends.push_back(times.size());times.push_back(t);}
    }
    int n=times.size();assert(n<=128);
    if(ends.size()<=deficiency)return true;
    vector<long long> M(n*n,INF);
    for(int i=0;i<n;++i)M[i*n+i]=0;
    for(int i=0;i+1<n;++i){
        bool low=false,high=false;
        for(int t=times[i];t<times[i+1];++t){low|=path[t]==0;high|=path[t]==top;}
        if(!high)M[i*n+i+1]=0;
        if(!low)M[(i+1)*n+i]=0;
    }
    for(int k=0;k<n;++k)for(int i=0;i<n;++i)if(M[i*n+k]<INF)for(int j=0;j<n;++j)if(M[k*n+j]<INF)
        M[i*n+j]=min(M[i*n+j],M[i*n+k]+M[k*n+j]);
    vector<vector<pair<int,long long>>> options;
    for(int v:ends){int t=times[v];vector<pair<int,long long>> o;
        for(int u:starts){int ss=times[u];if(ss>=t)break;
            bool low=false,high=false,below=false;
            for(int i=ss;i<t;++i){low|=path[i]==0;high|=path[i]==top;below|=path[i]<r;}
            if(!below)continue;
            long long area=prefix[t]-prefix[ss]-1LL*r*(t-ss);
            if(area==-1||(low&&high)||(low&&correction_possible(area+1,r))||(high&&correction_possible(-1-area,top-r)))o.push_back({u,-1-area});
        }
        options.push_back(move(o));
    }
    vector<int> order(ends.size());for(int i=0;i<(int)ends.size();++i)order[i]=i;
    sort(order.begin(),order.end(),[&](int a,int b){return options[a].size()<options[b].size();});
    auto dfs=[&](auto&& self,int i,int miss,const vector<long long>& C)->bool{
        if(i==(int)order.size())return true;
        int a=order[i],v=ends[a];
        for(auto [u,c]:options[a]){
            if(C[u*n+v]<c||C[v*n+u]<-c)continue;
            auto D=C;
            if(add_bound(D,n,u,v,c)&&add_bound(D,n,v,u,-c)&&self(self,i+1,miss,D))return true;
        }
        return miss<deficiency && self(self,i+1,miss+1,C);
    };
    return dfs(dfs,0,0,M);
}
bool projection_exists(const vector<int>& p){
    int k=p.size(),goal=0;
    vector<int>d(k),z(k),up(k),down(k),miss(k),path{0};
    vector<long long>prefix{0,0};
    for(int i=0;i<k;i++){d[i]=p[i]/3;z[i]=p[i]%3;goal+=2*d[i]+1;}
    auto dfs=[&](auto&& self,int h)->bool{
        ++projection_nodes;
        if((int)path.size()==goal+1){
            if(h!=k)return false;
            for(int q=2;q<k;++q)if(!simultaneous_level(path,prefix,q,k,z[q]))return false;
            return true;
        }
        if(h<k&&up[h]<d[h]+1){
            int bad=h>=2&&z[h]<2&&!possible_up(path,prefix,h,k);
            if(!bad||miss[h]<z[h]){
                ++up[h];miss[h]+=bad;path.push_back(h+1);prefix.push_back(prefix.back()+h+1);
                bool ok=self(self,h+1);
                prefix.pop_back();path.pop_back();miss[h]-=bad;--up[h];
                if(ok)return true;
            }
        }
        if(h>0&&down[h-1]<d[h-1]){
            ++down[h-1];path.push_back(h-1);prefix.push_back(prefix.back()+h-1);
            bool ok=self(self,h-1);
            prefix.pop_back();path.pop_back();--down[h-1];
            if(ok)return true;
        }
        return false;
    };
    return dfs(dfs,0);
}
void add_threshold(const vector<int>& p,int i,int u){
    if(i==(int)p.size()){trie[u].bad=true;return;}
    int d=p[i]/3,z=p[i]%3;
    for(int j=0;j<=min(z,d+1);j++)add_threshold(p,i+1,add(u,3*d+j));
}
string encode(const vector<int>& p){string s;for(int x:p)s+=char(x<10?'0'+x:'a'+x-10);return s;}
vector<int> decode(string s){vector<int>p;for(char ch:s){int x=ch>='0'&&ch<='9'?ch-'0':ch>='a'&&ch<='z'?ch-'a'+10:-1;assert(x>=0&&x/3<K&&!(x/3==0&&x%3==2));p.push_back(x);}return p;}
int wt(int st,int x){
        auto A=sym[st/(S*S*S)],B=sym[(st/(S*S))%S],C=sym[(st/S)%S],D=sym[st%S],E=sym[x];
        int w=E.g?E.d+1:(C.d>0?max(0,E.d+1-E.z):0);
        if(!E.g){
            if(C.d<K&&D.d<K)w=min(w,capacity[C.d][D.d][E.z]);
            if(C.d==1&&B.d==0)w=min(w,1);
            if(D.d==0&&C.d<K)w=min(w,C.d);
            if(C.d==1&&B.d==1&&A.d==0)w=min(w,2);
        }
        int credit=E.g&&C.d==1&&D.d==K?max(0,3*E.d-K):0;
        return den*w-num*E.d-(num-den)*credit;
}
vector<int> make_and_solve(const vector<string>& pats){
    trie.clear();trie.emplace_back(S);
    for(size_t u=0;u<trie.size()&&trie[u].depth<4;++u)for(int x=0;x<S;++x)add(u,x);
    for(auto line:pats)add_threshold(decode(line),0,0);
    queue<int> bfs;for(int x=0;x<S;++x){int v=trie[0].go[x];if(v<0)trie[0].go[x]=0;else{trie[v].fail=0;bfs.push(v);}}
    while(!bfs.empty()){int u=bfs.front();bfs.pop();int f=trie[u].fail;trie[u].bad|=trie[f].bad;for(int x=0;x<S;++x){int v=trie[u].go[x];if(v<0)trie[u].go[x]=trie[f].go[x];else{trie[v].fail=trie[f].go[x];bfs.push(v);}}}
    vector<int> states,idx(trie.size(),-1),off{0},to;
    for(int u=0;u<(int)trie.size();++u)if(trie[u].depth==4&&!trie[u].bad){
        int st=trie[u].last;bool valid=true;
        for(int j=0;j<4;j++){int x=st%S;st/=S;if(sym[x].d==0&&sym[x].z==2)valid=false;}
        if(valid){idx[u]=states.size();states.push_back(u);}
    }
    for(size_t i=0;i<states.size();++i){
        int st=states[i];
        assert(trie[st].depth>=4);
        for(int x=0;x<S;++x)if(allowed(trie[st].last,x)){
            int v=trie[st].go[x];if(trie[v].bad)continue;
            if(idx[v]<0){idx[v]=states.size();states.push_back(v);}
            to.push_back(idx[v]);
        }
        off.push_back(to.size());
    }
    int N=states.size(),M=to.size();
    cout<<"N="<<N<<" M="<<M<<" threshold profiles="<<pats.size()<<endl;
    vector<long long> h(N,0);
    vector<int> pred(N,-1),len(N,0);
    vector<char> in(N,1); deque<int> q;for(int u=0;u<N;++u)q.push_back(u);
    long long changes=0;int last=-1;
    while(!q.empty()){
        int u=q.front();q.pop_front();in[u]=0;
        for(int i=off[u];i<off[u+1];++i){
            int v=to[i],w=wt(trie[states[u]].last,trie[states[v]].last%S);
            if(h[v]<h[u]+w){
                h[v]=h[u]+w;pred[v]=u;len[v]=len[u]+1;++changes;
                if(len[v]>=N){last=v;break;}
                if(changes%8192==0){int x=v,y=v;while(x>=0&&y>=0&&pred[y]>=0){x=pred[x];y=pred[pred[y]];if(x>=0&&x==y){last=v;break;}}if(last>=0)break;}
                if(!in[v]){in[v]=1;if(!q.empty()&&h[v]>h[q.front()])q.push_front(v);else q.push_back(v);}
            }
        }
        if(last>=0)break;
    }
    if(last>=0){
        int v=last;
        for(int i=0;i<N&&v>=0;++i)v=pred[v];
        if(v>=0){int u=v;vector<int> cyc,syms;do{cyc.push_back(u);u=pred[u];}while(u>=0&&u!=v&&cyc.size()<=N);reverse(cyc.begin(),cyc.end());long long w=0;cout<<"CYCLE ";for(int z:cyc){int x=trie[states[z]].last%S;syms.push_back(x);cout<<x<<" ";w+=wt(trie[states[pred[z]]].last,x);}cout<<"weight "<<w<<endl;assert(w>0);return syms;}
        cerr<<"No reconstructible cycle"<<endl;exit(4);
    }
    long long maxh=*max_element(h.begin(),h.end());
    for(int u=0;u<N;++u)for(int i=off[u];i<off[u+1];++i){int v=to[i];if(h[v]<h[u]+wt(trie[states[u]].last,trie[states[v]].last%S))exit(3);}
    cout<<"verified potential max "<<maxh<<" changes "<<changes<<endl;
    return {};
}
int main(int argc,char**argv){
    if(argc!=2){cerr<<"usage: checker pattern-file"<<endl;return 5;}
    K=9;num=13;den=10;S=3*(K+1);P3=S*S*S;P4=P3*S;
    for(int d=0;d<=K;++d)for(int z=0;z<3;++z)sym.push_back({d,z==0,z});
    init_capacity();
    vector<string> pats;unordered_set<string> seen;ifstream f(argv[1]);
    if(!f){cerr<<"cannot read profiles"<<endl;return 5;}
    string line;while(getline(f,line))if(!line.empty()){
        if(!seen.insert(line).second){cerr<<"duplicate profile"<<endl;return 5;}
        auto p=decode(line);
        if(p.size()<3||projection_exists(p)){cerr<<"nonexcluded profile "<<line<<endl;return 5;}
        pats.push_back(line);
    }
    if(pats.empty())return 5;
    cout<<"verified "<<pats.size()<<" threshold profiles, "<<projection_nodes<<" projection nodes"<<endl;
    auto cycle=make_and_solve(pats);
    if(!cycle.empty()){cerr<<"not certified"<<endl;return 2;}
    cout<<"PASS: 10 W <= 13 D (uniform boundary error removed by repetition)"<<endl;
}
