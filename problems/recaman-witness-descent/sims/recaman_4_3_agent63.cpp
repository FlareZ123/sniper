
#include <algorithm>
#include <cassert>
#include <deque>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
#include <queue>
using namespace std;
struct Sym { int d,g,z; };
struct Node { vector<int> go; int fail=0,last=0,depth=0,par=-1,letter=-1; bool bad=false; Node(int S):go(S,-1){} };
int K,S,P3,P4;
vector<Sym> sym;
vector<Node> trie;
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
    if(ew>=2 && C.d==1 && B.d==0)return false;
    if(E.g && C.d==1 && D.d<min(3*E.d,K))return false;
    if(ew>0 && D.d==0 && C.d<min(ew,K))return false;
    if(ew>=2&&C.d==1&&dw>=2&&B.d==1&&C.g&&A.d==1)return false;
    // Agent45 E/G and Agent14 T,N,E.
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
bool possible_up(const vector<int>& path,const vector<long long>& prefix,int q,int top){
    int t=(int)path.size()-1,r=q-1;
    bool low=false,high=false,below=false;
    for(int s=t-1;s>=0;--s){
        int a=path[s];low|=a==0;high|=a==top;below|=a<r;
        if(a!=r||!below)continue;
        long long area=prefix[t]-prefix[s]-1LL*r*(t-s);
        if(area==-1||(low&&area>=-1)||(high&&area<=-1)||(low&&high))return true;
    }
    return false;
}
bool projection_exists(const vector<int>& p){
    int k=p.size(),goal=0;
    vector<int>d(k),z(k),up(k),down(k),miss(k),path{0};
    vector<long long>prefix{0,0};
    for(int i=0;i<k;i++){d[i]=p[i]/3;z[i]=p[i]%3;goal+=2*d[i]+1;}
    auto dfs=[&](auto&& self,int h)->bool{
        ++projection_nodes;
        if((int)path.size()==goal+1)return h==k;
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

int main(int argc,char**argv){
    K=7;int num=4,den=3;
    if(argc!=2){cerr<<"usage: checker pattern-file"<<endl;return 5;}
    S=3*(K+1);P3=S*S*S;P4=P3*S;
    for(int d=0;d<=K;d++)for(int z=0;z<3;z++)sym.push_back({d,z==0,z});
    trie.emplace_back(S);
    // Full depth-four suffix trie plus the exact forbidden patterns.
    for(size_t u=0;u<trie.size()&&trie[u].depth<4;++u)for(int x=0;x<S;++x)add(u,x);
    int nf=0;
    ifstream f(argv[1]);if(!f){cerr<<"cannot read pattern file"<<endl;return 5;}
    string line;while(getline(f,line)){
        if(line.empty())continue;
        vector<int> p;
        for(char ch:line){
            int x=ch>='0'&&ch<='9'?ch-'0':ch>='a'&&ch<='z'?ch-'a'+10:-1;
            if(x<0||x/3>=K||(x/3==0&&x%3==2)){cerr<<"invalid profile"<<endl;return 5;}
            p.push_back(x);
        }
        if(p.size()<3||projection_exists(p)){cerr<<"nonexcluded profile "<<line<<endl;return 5;}
        add_threshold(p,0,0);++nf;
    }
    if(nf==0){cerr<<"empty pattern file"<<endl;return 5;}
    cout<<"verified "<<nf<<" threshold profiles, "<<projection_nodes<<" projection nodes"<<endl;
    queue<int> bfs;for(int x=0;x<S;++x){int v=trie[0].go[x];if(v<0)trie[0].go[x]=0;else{trie[v].fail=0;bfs.push(v);}}
    while(!bfs.empty()){int u=bfs.front();bfs.pop();int f=trie[u].fail;trie[u].bad|=trie[f].bad;for(int x=0;x<S;++x){int v=trie[u].go[x];if(v<0)trie[u].go[x]=trie[f].go[x];else{trie[v].fail=trie[f].go[x];bfs.push(v);}}}
    auto wt=[&](int st,int x){
        auto A=sym[st/(S*S*S)],B=sym[(st/(S*S))%S],C=sym[(st/S)%S],D=sym[st%S],E=sym[x];
        int w=E.g?E.d+1:(C.d>0?max(0,E.d+1-E.z):0);
        if(!E.g){
            if(C.d==1&&B.d==0)w=min(w,1);
            if(D.d==0&&C.d<K)w=min(w,C.d);
            if(C.d==1&&B.d==1&&A.d==0)w=min(w,2);
        }
        int credit=E.g&&C.d==1&&D.d==K?max(0,3*E.d-K):0;
        return den*w-num*E.d-(num-den)*credit;
    };
    vector<int> states,idx(trie.size(),-1),off{0},to;
    for(int u=0;u<(int)trie.size();++u)if(trie[u].depth==4&&!trie[u].bad){
        int st=trie[u].last;bool valid=true;
        for(int j=0;j<4;j++){int x=st%S;st/=S;if(sym[x].d==0&&sym[x].z==2)valid=false;}
        if(valid){idx[u]=states.size();states.push_back(u);}
    }
    for(size_t i=0;i<states.size();++i){
        int st=states[i];
        if(trie[st].depth<4)return 6;
        for(int x=0;x<S;++x)if(allowed(trie[st].last,x)){
            int v=trie[st].go[x];if(trie[v].bad)continue;
            if(idx[v]<0){idx[v]=states.size();states.push_back(v);}
            to.push_back(idx[v]);
        }
        off.push_back(to.size());
    }
    int N=states.size(),M=to.size();
    cout<<"N="<<N<<" M="<<M<<" threshold profiles="<<nf<<endl;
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
                if(changes%65536==0){int x=v,y=v;while(x>=0&&y>=0&&pred[y]>=0){x=pred[x];y=pred[pred[y]];if(x>=0&&x==y){last=v;break;}}if(last>=0)break;}
                if(!in[v]){in[v]=1;if(!q.empty()&&h[v]>h[q.front()])q.push_front(v);else q.push_back(v);}
            }
        }
        if(last>=0)break;
    }
    if(last>=0){
        cout<<"positive cycle suspected after "<<changes<<" changes"<<endl;
        int v=last;
        for(int i=0;i<N&&v>=0;++i)v=pred[v];
        if(v>=0){int u=v;vector<int> cyc;do{cyc.push_back(u);u=pred[u];}while(u>=0&&u!=v&&cyc.size()<=N);reverse(cyc.begin(),cyc.end());long long w=0;cout<<"CYCLE ";for(int z:cyc){int x=trie[states[z]].last%S;cout<<x<<" ";w+=wt(trie[states[pred[z]]].last,x);}cout<<"weight "<<w<<endl;}
        return 2;
    }
    long long maxh=*max_element(h.begin(),h.end());
    for(int u=0;u<N;++u)for(int i=off[u];i<off[u+1];++i){int v=to[i];if(h[v]<h[u]+wt(trie[states[u]].last,trie[states[v]].last%S))return 3;}
    cout<<"verified potential max "<<maxh<<" changes "<<changes<<endl;
    cout<<"PASS: 3 W <= 4 D (uniform boundary error removed by repetition)"<<endl;
    return 0;
}
