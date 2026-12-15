// Exact threshold search for short-bad scalar multisets modulo 17^2.
// Arguments: maximum zero-sum length k, maximum residue height U, target mass.
// Exit 0: excluded; exit 1: feasible witness; exit 2: invalid arguments.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=17,Q=P*P;
using DP=array<array<short,P>,P>;
using Caps=array<int,P>;
int K,U,target,H,inv[Q],cnt[P],lift[P];
long long nodes=0,total_nodes=0;
bool found=false;
bool plane3=false; int s0=0,t0=0;
bool parallel_ok(){
    vector<pair<int,int>> layers; if(s0)layers.push_back({s0,t0});
    for(int b=1;b<P;b++)if(cnt[b]){int n=cnt[b];layers.push_back({(n+2)/3,n-n/3});}
    sort(layers.begin(),layers.end(),greater<pair<int,int>>());
    if(layers.size()>=3 && layers[0].first+layers[1].first+layers[2].first>19)return false;
    for(int i=0;i<(int)layers.size();i++)for(int j=0;j<(int)layers.size();j++)if(i!=j && layers[i].second+layers[j].first>19)return false;
    return true;
}
// Balanced squarefree layers, restricted-choice Kneser criterion.
// This is a sufficient obstruction, never a feasibility claim.
struct Layer {int label,size;};
bool pool_certificate(int mode,int flip){
    vector<Layer> layers;
    for(int b=1;b<P;b++)for(int l=0;l<3;l++){
        int s=(cnt[b]+2-l)/3;
        if(s>0)layers.push_back({b,s});
    }
    int used=0;
    for(int side=0;side<2;side++){
        int need=(side^flip)?16:17;
        while(need>0){
            int best=-1,br=0,bs=0,be=0,score=-100000;
            for(int i=0;i<(int)layers.size();i++)for(int r=1;r<layers[i].size;r++){
                int e=min({need,16,r*(layers[i].size-r)}),s=r+(e+r-1)/r;
                if(s>layers[i].size||used+r>17)continue;
                int v=mode==0?100*e/r-10*r-s:mode==1?100*e-30*r-s:100*e-5*r-s;
                if(v>score){best=i;br=r;bs=s;be=e;score=v;}
            }
            if(best<0)return false;
            layers[best].size-=bs;need-=be;used+=br;
        }
    }
    int rem[P]={};for(auto l:layers)rem[l.label]+=l.size;
    int z=17-used,cap=0;
    for(int b=1;b<P;b++)cap+=min(z,rem[b]);
    return cap>=16;
}
bool kneser(){for(int m=0;m<3;m++)for(int f=0;f<2;f++)if(pool_certificate(m,f))return true;return false;}
int mod(int x){ x%=Q; return x<0?x+Q:x; }
// -1: empty; -2: at least two distinct sums; otherwise one sum modulo Q.
void merge_sum(short &x,int y){
    if(y==-1||x==-2)return;
    if(x==-1)x=y; else if(x!=y)x=-2;
}
DP extend(const DP &a,int b,int l,int m){
    DP z=a;
    for(int y=1;y<=min(m,K);++y)
        for(int len=0;len+y<=K;++len)
            for(int r=0;r<P;++r)if(a[len][r]!=-1){
                int s=(r+y*b)%P;
                int v=a[len][r]<0?-2:mod(a[len][r]+y*l);
                merge_sum(z[len+y][s],v);
            }
    return z;
}
struct Opt{int b,cap,threshold,forced;};
// All zero-residue sublists using y copies of the new residue require y*l=-v.
// Since y<=K<P, this either fixes a unique lift or forbids that multiplicity.
Opt get(const DP &a,int b,int cap){
    int val=-1,thr=cap+1;
    for(int y=1;y<=min(cap,K);++y){
        int r=(P-y*b%P)%P,v=-1;
        for(int len=0;len+y<=K;++len){
            int c=a[len][r];
            if(c==-1)continue;
            if(c==-2||(v!=-1&&v!=c))return {b,y-1,thr,val};
            v=c;
        }
        if(v!=-1){
            int q=mod(-v*inv[y]);
            if(q%P!=b)return {b,y-1,thr,val};
            if(val==-1){val=q;thr=y;}
            else if(val!=q)return {b,y-1,thr,val};
        }
    }
    return {b,cap,thr,val};
}
void dfs(const DP &a,Caps caps,int mass){
    if(found)return;
    ++nodes;
    if(plane3&&!parallel_ok())return;
    if(plane3&&mass>=40&&kneser())return;
    if(mass>=target){
        for(int len=0;len<=K;++len)assert(a[len][0]==-1||a[len][0]==0);
        found=true;
        cout<<"WITNESS H="<<H<<" mass="<<mass<<"\n";
        for(int b=1;b<P;++b)if(cnt[b])cout<<b<<':'<<cnt[b]<<':'<<lift[b]<<' ';
        cout<<'\n';return;
    }
    vector<Opt> os; int upper=0;
    for(int b=2;b<P;++b)if(caps[b]>0){
        auto o=get(a,b,caps[b]);
        if(plane3){while(o.cap>0){cnt[b]=o.cap;bool ok=parallel_ok();cnt[b]=0;if(ok)break;--o.cap;}}
        caps[b]=o.cap;upper+=o.cap;
        if(o.cap)os.push_back(o);
    }
    if(mass+upper<target)return;
    // Any completion reaching target has a first label of height >= th.
    int th=1;
    for(int t=2;t<=H;++t){
        int low=0;for(auto &o:os)low+=min(o.cap,t-1);
        if(mass+low<target)th=t;else break;
    }
    sort(os.begin(),os.end(),[](const Opt &a,const Opt &b){
        if(a.cap!=b.cap)return a.cap>b.cap;
        if(a.threshold!=b.threshold)return a.threshold<b.threshold;
        return a.b<b.b;
    });
    for(auto &o:os){
        int b=o.b;
        if(o.cap<th)continue;
        if(mass+upper<target)return;
        upper-=o.cap;caps[b]=0;
        int lo=max(th,target-mass-upper);
        for(int m=o.cap;m>=lo&&!found;--m){
            cnt[b]=m;
            if(m>=o.threshold){
                assert(o.forced>=0);lift[b]=o.forced;
                dfs(extend(a,b,lift[b],m),caps,mass+m);
            }else{
                for(int j=0;j<P&&!found;++j){
                    lift[b]=b+P*j;
                    dfs(extend(a,b,lift[b],m),caps,mass+m);
                }
            }
            cnt[b]=0;
        }
        // Later choices can be first high label only if this one stays low.
        caps[b]=min(o.cap,th-1);upper+=caps[b];
    }
}
int main(int argc,char **argv){
    if(argc!=4&&argc!=7)return 2;
    if(argc==7){plane3=atoi(argv[4]);s0=atoi(argv[5]);t0=atoi(argv[6]);}
    K=atoi(argv[1]);U=atoi(argv[2]);target=atoi(argv[3]);
    if(K<1||K>=P||U<1||target<1)return 2;
    for(int i=1;i<Q;++i)for(int j=1;j<Q;++j)if(i*j%Q==1){inv[i]=j;break;}
    int lower=(target+P-2)/(P-1);
    for(H=U;H>=lower&&!found;--H){
        nodes=0;DP a;for(auto &r:a)r.fill(-1);a[0][0]=0;
        a=extend(a,1,1,H);
        Caps c;c.fill(H);c[0]=c[1]=0;cnt[1]=H;lift[1]=1;
        dfs(a,c,H);total_nodes+=nodes;
        cout<<"H="<<H<<" nodes="<<nodes<<" found="<<found<<'\n';
    }
    cout<<"k="<<K<<" U="<<U<<" target="<<target<<" nodes="<<total_nodes
        <<" result="<<(found?"FEASIBLE":"EXCLUDED")<<'\n';
    return found?1:0;
}
