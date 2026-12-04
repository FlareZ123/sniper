#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <cassert>
using namespace std;
using Mask8=array<int,8>;using M6=array<int,6>;
int pc[256];vector<int> low,trip;vector<pair<int,int>> pairs;
vector<M6> ms,orig;
uint64_t total,bad,initial,switched,highseq;
int N,HH,HL,LL;
void gen_match(M6 &p,int pos,int left){
    if(!left){ms.push_back(p);return;}
    int a=__builtin_ctz((unsigned)left);left^=1<<a;
    for(int b=a+1;b<N;b++)if(left>>b&1){p[pos]=a;p[pos+1]=b;gen_match(p,pos+2,left^(1<<b));}
}
bool hall(const array<int,4>&s){
    for(int i=1;i<16;i++){int u=0;for(int j=0;j<4;j++)if(i>>j&1)u|=s[j];if(pc[u]<__builtin_popcount((unsigned)i))return false;}return true;
}
bool embed(const Mask8&x,const M6&p){
    int a=x[p[0]],b=x[p[1]],c=x[p[2]],d=x[p[3]],e=x[p[4]],f=x[p[5]];
    return hall({255^(a|c|e),255^(a|d|f),255^(b|c|f),255^(b|d|e)})||hall({255^(b|c|e),255^(b|d|f),255^(a|c|f),255^(a|d|e)});
}
bool blue(const Mask8&x,int i,int j){return (i^1)==j||(pc[x[i]]>=2&&pc[x[j]]>=2&&pc[x[i]|x[j]]>=4);}
void check(const Mask8&x){
    ++total;
    for(auto&p:orig)if(embed(x,p)){++initial;return;}
    for(auto&p:ms)if(blue(x,p[0],p[1])&&blue(x,p[2],p[3])&&blue(x,p[4],p[5])&&embed(x,p)){++switched;return;}
    ++bad;
    assert(N==8 && HL==0 && (HH==3||HH==4));
    assert((x[0]&x[1])==0);
    for(int t:x)if(pc[t]==3)assert(t==x[0]||t==x[1]);else assert(pc[t]==1 && !(t&(x[0]|x[1])));
}
void run(int n,int hh,int hl){
    N=n;HH=hh;HL=hl;LL=N/2-HH-HL;
    ms.clear();orig.clear();M6 p;
    for(int i=0;i<(1<<N);i++)if(pc[i]==6)gen_match(p,0,i);
    assert(ms.size()==(N==6?15:420));
    if(N==6)orig.push_back({0,1,2,3,4,5});else for(int skip=0;skip<4;skip++){
        M6 q;int z=0;for(int j=0;j<4;j++)if(j!=skip){q[z++]=2*j;q[z++]=2*j+1;}orig.push_back(q);
    }
    total=bad=initial=switched=highseq=0;Mask8 x{};vector<int> hi,lo;
    for(int i=0;i<2*HH;i++)hi.push_back(i);
    for(int h=0;h<HL;h++){hi.push_back(2*HH+2*h);lo.push_back(2*HH+2*h+1);}
    auto rl=[&](auto&&self,int h,int l,int first)->void{
        if(h<(int)lo.size()){for(int j:low){x[lo[h]]=j;self(self,h+1,l,0);}return;}
        if(l<LL){for(int j=first;j<(int)pairs.size();j++){
            x[2*(HH+HL+l)]=pairs[j].first;x[2*(HH+HL+l)+1]=pairs[j].second;self(self,h,l+1,j);
        }return;}
        check(x);
    };
    // Partition A by membership in the already assigned high masks. Within
    // each block only the intersection cardinality of the next mask matters.
    auto rh=[&](auto&&self,int h,vector<int> parts)->void{
        if(h==(int)hi.size()){++highseq;rl(rl,0,0,0);return;}
        for(int t:trip){
            if(h==1&&t==x[hi[0]])continue; // anchor is a distinct HH pair
            bool ok=true;for(int j=0;j<h;j++)if(pc[x[hi[j]]&t]==1){ok=false;break;}
            if(!ok)continue;
            for(int b:parts){int z=t&b,r=b;while(z){int bit=r&-r;if(!(bit&z)){ok=false;break;}r^=bit;z^=bit;}if(!ok)break;}
            if(!ok)continue;
            x[hi[h]]=t;vector<int> next;
            for(int b:parts){if(b&t)next.push_back(b&t);if(b&~t)next.push_back(b&~t);}
            self(self,h+1,next);
        }
    };
    rh(rh,0,{255});
    cout<<N<<' '<<HH<<' '<<HL<<' '<<LL<<' '<<highseq<<' '<<total<<' '<<initial<<' '<<switched<<' '<<bad<<endl;
}
int main(){
    for(int i=0;i<256;i++){pc[i]=__builtin_popcount((unsigned)i);if(pc[i]<=2)low.push_back(i);if(pc[i]==3)trip.push_back(i);}
    for(size_t i=0;i<low.size();i++)for(size_t j=i;j<low.size();j++)pairs.emplace_back(low[i],low[j]);
    cout<<"N HH HL LL highseq total initial switched bad\n";
    run(6,1,0);run(6,1,1);
    for(int hh=1;hh<=4;hh++)for(int hl=0;hh+hl<=4;hl++){
        int ll=4-hh-hl;
        if(ll>=2 || (ll>=1&&hl>=1))continue; // contains a certified six-endpoint submatching
        run(8,hh,hl);
    }
}
