// Residual adjacent/multisite repair formula; each emitted clause has an A110 witness.
// This enumerates only fixed-miss paths, rather than all proper rim words.
// ./w7repair prefix freeMask [seedphase=0] [subgroup=1]
// For A110's Lean witness checker, use seedphase=0 and subgroup=1, and prefix cert-1-MASK.
#define main w7_cut_main
#include "w7_cut_agent31.cpp"
#undef main
#include <map>
#include <sstream>
struct W{char kind;int h,k,n,i,a,b,x,y;};
int main(int argc,char**argv){if(argc<3)return 2;string prefix=argv[1];int m=atoi(argv[2]);seedphase=argc>3&&atoi(argv[3]);if(argc>4)subgroup=atoi(argv[4]);assert(m>0&&m<128&&subgroup>=1&&subgroup<256&&(subgroup&1));for(int a=0;a<8;a++)for(int b=0;b<8;b++)if((subgroup>>a&1)&&(subgroup>>b&1))assert(subgroup>>(a^b)&1);
    map<vector<int>,W>C;uint64_t worlds=0;int maxwidth=0;
    for(int h=0;h<8;h++)for(int k=h+1;k<8;k++){bool canon=true;for(int d=0;d<8;d++)if(subgroup>>d&1)if(make_pair(min(h^d,k^d),max(h^d,k^d))<make_pair(h,k)){canon=false;break;}if(!canon)continue;
        vector<int>D;for(int x=0;x<8;x++)if(x!=h&&x!=k)D.push_back(x);array<int,7>w{};
        auto fixedMiss=[&](int i,int a,int x,int b){return (m>>i&1)||(sg(i,h,a,b)!=x&&sg(i,k,a,b)!=x);};
        auto rec=[&](auto&&self,int i)->void{if(i==7){if(w[6]==w[0]||!fixedMiss(6,w[5],w[6],w[0])||!fixedMiss(0,w[6],w[0],w[1]))return;
            int code=0;for(int j=6;j>=0;j--)code=8*code+w[j];if(subgroup>>(h^k)&1){int trans=0;for(int j=6;j>=0;j--)trans=8*trans+(w[j]^(h^k));if(trans<code)return;}
            vector<int>cl;for(int j=0;j<7;j++)if(m>>j&1){int a=w[(j+6)%7],b=w[(j+1)%7],x=w[j];cl.push_back(hit(j,h,a,b,x));cl.push_back(hit(j,k,a,b,x));}sort(cl.begin(),cl.end());cl.erase(unique(cl.begin(),cl.end()),cl.end());C.emplace(cl,W{'w',h,k,code,0,0,0,0,0});worlds++;return;}
            for(int x:D)if(i==0||x!=w[i-1]){w[i]=x;if(i>=2&&!fixedMiss(i-1,w[i-2],w[i-1],w[i]))continue;self(self,i+1);}};rec(rec,0);
    }
    cerr<<"mask "<<m<<" group "<<subgroup<<" residual worlds "<<worlds<<" distinct "<<C.size()<<'\n';
    for(int i=0;i<7;i++)if(m>>i&1)for(int h=0;h<8;h++)if(rep(h)==h)for(int a=0;a<8;a++)if(a!=h)for(int b=0;b<8;b++)if(b!=h){vector<int>v,xs;for(int x=0;x<8;x++)if(x!=h&&x!=a&&x!=b){v.push_back(hit(i,h,a,b,x));xs.push_back(x);}vector<int>dom=v;sort(dom.begin(),dom.end());C.emplace(dom,W{'d',h,0,0,i,a,b,0,0});for(int j=0;j<(int)v.size();j++)for(int l=0;l<j;l++){vector<int>cl={-v[j],-v[l]};sort(cl.begin(),cl.end());C.emplace(cl,W{'m',h,0,0,i,a,b,xs[l],xs[j]});}}
    Writer out(prefix);ofstream wit(prefix+".wit");for(auto&[cl,w]:C){out.clause(cl);if(w.kind=='w')wit<<"w "<<w.h<<' '<<w.k<<' '<<w.n<<'\n';else if(w.kind=='d')wit<<"d "<<w.i<<' '<<w.h<<' '<<w.a<<' '<<w.b<<'\n';else wit<<"m "<<w.i<<' '<<w.h<<' '<<w.a<<' '<<w.b<<' '<<w.x<<' '<<w.y<<'\n';}out.close();return 0;
}
