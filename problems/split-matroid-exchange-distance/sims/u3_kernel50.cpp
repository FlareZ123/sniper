#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXN=7, MAXMASK=1<<MAXN;
int n,full,D;
int pc(int x){return __builtin_popcount((unsigned)x);}
struct G {
    array<int,3> s{};
    int c[MAXN]{}, m[MAXN][MAXN]{}, dup=0,N=0;
    int inside[MAXMASK]{}, cross[MAXMASK]{};
    int tri[MAXN]{}, bm[MAXN][MAXN]{};
    vector<pair<int,int>> pairs;
    bool typeP=false;
    void finish(){
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
            if(m[i][j]==3)dup|=(1<<i)|(1<<j);
            for(int k=0;k<m[i][j];k++)pairs.push_back({i,j});
        }
        N=n-pc(dup); typeP=(s[0]==s[1]||s[0]==s[2]||s[1]==s[2]);
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(m[i][j]==2 && !c[i] && !c[j]){
            int a=-1,b=-1;
            for(int k=0;k<n;k++)if(k!=i&&k!=j){if(m[i][k])a=k;if(m[j][k])b=k;}
            assert(a>=0&&b>=0);
            if(a==b){assert(!tri[a]);tri[a]=(1<<i)|(1<<j);}
            else {bm[a][b]++;bm[b][a]++;}
        }
        for(int S=1;S<=full;S++){
            int i=__builtin_ctz((unsigned)S),T=S^(1<<i);
            inside[S]=inside[T];
            for(int j=0;j<n;j++)if(T>>j&1)inside[S]+=m[i][j];
        }
        for(int S=0;S<=full;S++)cross[S]=D-inside[S]-inside[full^S];
        assert((int)pairs.size()==D);
    }
    void print(ostream& o)const{
        o<<s[0]<<s[1]<<s[2]<<":";
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)o<<m[i][j];
    }
};
// Enumerate all loopless multigraphs with prescribed degrees, fixing rows in increasing order.
void gen_graphs(array<int,3>s,function<void(const G&)> cb){
    G g;g.s=s;for(int i:s)g.c[i]++;
    int deg[MAXN];for(int i=0;i<n;i++)deg[i]=3-g.c[i];
    function<void(int)> row;
    function<void(int,int,int)> fill=[&](int i,int j,int left){
        if(j==n){if(left==0)row(i+1);return;}
        for(int x=0;x<=min(left,deg[j]);x++){
            g.m[i][j]=g.m[j][i]=x;deg[j]-=x;
            fill(i,j+1,left-x);deg[j]+=x;
        }
        g.m[i][j]=g.m[j][i]=0;
    };
    row=[&](int i){
        if(i==n){G h=g;h.finish();cb(h);return;}
        fill(i,i+1,deg[i]);
    };
    row(0);
}
vector<G> canonicalX(bool P){
    vector<G> out;
    array<int,3>s=P?array<int,3>{0,0,1}:array<int,3>{0,1,2};
    vector<int> p(n);iota(p.begin(),p.end(),0);
    vector<vector<int>> perms;
    int fixed=P?2:3;
    do{perms.push_back(p);}while(next_permutation(p.begin()+fixed,p.end()));
    gen_graphs(s,[&](const G& g){
        if(g.N>5)return;
        string key;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)key+=char('0'+g.m[i][j]);
        for(auto& q:perms){string z;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)z+=char('0'+g.m[q[i]][q[j]]);if(z<key)return;}
        out.push_back(g);
    });
    return out;
}
struct Pattern{int O,p,center,b;int mate[MAXN];};
// Necessary patterns, not sufficient conditions for a realization as bases.
vector<Pattern> patterns(const G& Z,const G& W,int connectors){
    int uniq=0;for(int l=0;l<3;l++)if(W.m[Z.s[l]][W.s[l]])uniq|=1<<Z.s[l];
    vector<Pattern> out;
    for(int center=-1;center<n;center++){
        int p=center>=0;
        if(p&&!W.tri[center])continue;
        if(connectors>p)continue;
        int pm=p?(1<<center):0;
        for(int M=uniq;;M=(M-1)&uniq){
            if(!(M&pm)){
                int O=M|pm,o=pc(M),j=0;for(int l:Z.s)j+=(O>>l)&1;
                if(Z.N<=3+4*o-2*j && (O&W.dup)==0 && Z.inside[O]>=2*p && 2*p+j<=3*(o+p)){
                    bool pwok=true;
                    if(p){
                        int good=O&~W.tri[center];
                        if(!(good&pm)||Z.inside[good]==Z.inside[good&~pm]||!Z.inside[good&~pm])pwok=false;
                    }
                    if(pwok){
                        int H=full^O, E=Z.inside[O];
                        vector<pair<int,int>> hh;
                        for(int i=0;i<n;i++)if(H>>i&1)for(int j=i+1;j<n;j++)if((H>>j&1)&&Z.m[i][j])hh.push_back({i,j});
                        Pattern a{};a.O=O;a.p=p;a.center=center;fill(begin(a.mate),end(a.mate),-1);
                        function<void(int,int,int)> rec=[&](int pos,int used,int b){
                            if(b+2*p>E||3*p+2*b>W.N||2*(p+b)+(W.typeP?2:3)>W.N)return;
                            if(pos==(int)hh.size()){
                                a.b=b;out.push_back(a);return;
                            }
                            auto [i,j]=hh[pos];int mask=(1<<i)|(1<<j);
                            if(W.m[i][j] && !(used&mask)){
                                a.mate[i]=j;a.mate[j]=i;
                                rec(pos+1,used|mask,b);a.mate[i]=a.mate[j]=-1;
                            }
                            if(Z.m[i][j]==1&&W.bm[i][j])rec(pos+1,used,b+1);
                        };
                        rec(0,0,0);
                    }
                }
            }
            if(!M)break;
        }
    }
    return out;
}
int goodCut(const G& X,const G& Y){
    for(int S=1;S<full;S++){
        if(!(S&1))continue;
        int T=full^S, sd=0;
        for(int l=0;l<3;l++)sd+=((S>>X.s[l])^(S>>Y.s[l]))&1;
        int ub2=2*D-X.cross[S]-Y.cross[S]+sd;
        if(ub2<=3)return S;
        if(ub2<=5 && ((!X.inside[S]&&!Y.inside[S])||(!X.inside[T]&&!Y.inside[T])))return S;
    }
    return 0;
}
bool pairedPatterns(const G& X,const G& Y,const vector<Pattern>& A,const vector<Pattern>& B){
    int multi=0;for(int i=0;i<n;i++)if(X.c[i]>=2||Y.c[i]>=2)multi|=1<<i;
    for(auto& a:A)for(auto& b:B)if(!(a.O&b.O&~multi))return true;
    return false;
}
int main(int argc,char**argv){
    n=argc>1?stoi(argv[1]):7;assert(n==3||n==5||n==7);full=(1<<n)-1;D=(3*n-3)/2;
    uint64_t all=0,structural=0,coherent=0,cut=0,res=0;
    for(bool P:{false,true}){
        auto xs=canonicalX(P);cerr<<"n="<<n<<" P="<<P<<" X reps="<<xs.size()<<"\n";
        if(xs.empty())continue;
        for(int s0=0;s0<n;s0++)for(int s1=0;s1<n;s1++)for(int s2=0;s2<n;s2++){
            array<int,3>s{s0,s1,s2};if(s0==s1&&s1==s2)continue;
            if(s0==xs[0].s[0]||s1==xs[0].s[1]||s2==xs[0].s[2])continue;
            gen_graphs(s,[&](const G& Y){
                if(Y.typeP&&Y.N>5)return;
                for(const G& X:xs){
                    if(X.N>Y.N)continue;
                    all++;
                    bool aligned=false;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(X.m[i][j]==3&&Y.m[i][j]==3)aligned=true;
                    if(aligned)continue;
                    int connectors=pc(X.dup&Y.dup);if(connectors>1)continue;
                    structural++;
                    auto a=patterns(X,Y,connectors);if(a.empty())continue;
                    auto b=patterns(Y,X,connectors);if(b.empty()||!pairedPatterns(X,Y,a,b))continue;
                    coherent++;
                    int s=goodCut(X,Y);if(s){cut++;cout<<n<<" ";X.print(cout);cout<<" ";Y.print(cout);cout<<" "<<s<<"\n";continue;}
                    res++;cout<<n<<" ";X.print(cout);cout<<" ";Y.print(cout);cout<<"\n";
                }
            });
        }
        cerr<<"done P="<<P<<" cumulative all="<<all<<" structural="<<structural<<" coherent="<<coherent<<" cut="<<cut<<" residual="<<res<<"\n";
    }
    cerr<<"TOTAL n="<<n<<" all="<<all<<" structural="<<structural<<" coherent="<<coherent<<" cut="<<cut<<" residual="<<res<<"\n";
    assert(res==0);
}
