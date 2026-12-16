#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using Mask8=array<int,8>; using M6=array<int,6>;
int pc[256]; vector<int> low; vector<pair<int,int>> pairs;
vector<M6> ms,orig; uint64_t total,initial,switched,bad;
void gen(M6& p,int pos,int left){
    if(!left){ms.push_back(p);return;}
    int a=__builtin_ctz((unsigned)left);left^=1<<a;
    for(int b=a+1;b<8;b++)if(left>>b&1){p[pos]=a;p[pos+1]=b;gen(p,pos+2,left^(1<<b));}
}
bool hall(const array<int,4>& s){
    for(int i=1;i<16;i++){int u=0;for(int j=0;j<4;j++)if(i>>j&1)u|=s[j];if(pc[u]<pc[i])return false;}return true;
}
bool embed(const Mask8& x,const M6& p){
    int a=x[p[0]],b=x[p[1]],c=x[p[2]],d=x[p[3]],e=x[p[4]],f=x[p[5]];
    return hall({255^(a|c|e),255^(a|d|f),255^(b|c|f),255^(b|d|e)})||
           hall({255^(b|c|e),255^(b|d|f),255^(a|c|f),255^(a|d|e)});
}
bool blue(const Mask8& x,int i,int j){return (i^1)==j||(pc[x[i]]>=2&&pc[x[j]]>=2&&pc[x[i]|x[j]]>=4);}
void check(const Mask8& x){
    ++total;
    for(auto& p:orig)if(embed(x,p)){++initial;return;}
    for(auto& p:ms)if(blue(x,p[0],p[1])&&blue(x,p[2],p[3])&&blue(x,p[4],p[5])&&embed(x,p)){++switched;return;}
    ++bad;
}
void run(int hh,int hl){
    int ll=4-hh-hl;
    Mask8 x{}; x[0]=31; x[1]=224;
    vector<int> lo;
    for(int j=2;j<2*hh;j++)x[j]=224;
    for(int j=0;j<hl;j++){x[2*hh+2*j]=224;lo.push_back(2*hh+2*j+1);}
    total=initial=switched=bad=0;
    auto rec=[&](auto&& self,int h,int l,int first)->void{
        if(h<(int)lo.size()){for(int t:low){x[lo[h]]=t;self(self,h+1,l,0);}return;}
        if(l<ll){for(int j=first;j<(int)pairs.size();j++){
            x[2*(hh+hl+l)]=pairs[j].first;x[2*(hh+hl+l)+1]=pairs[j].second;
            self(self,h,l+1,j);
        }return;}
        check(x);
    };
    rec(rec,0,0,0);
    cout<<hh<<' '<<hl<<' '<<ll<<' '<<total<<' '<<initial<<' '<<switched<<' '<<bad<<endl;
    assert(bad==0 && total==initial+switched);
}
int main(){
    for(int i=0;i<256;i++){pc[i]=__builtin_popcount((unsigned)i);if(pc[i]<=2)low.push_back(i);}
    for(size_t i=0;i<low.size();i++)for(size_t j=i;j<low.size();j++)pairs.emplace_back(low[i],low[j]);
    M6 p;for(int i=0;i<256;i++)if(pc[i]==6)gen(p,0,i);
    assert(ms.size()==420);
    for(int skip=0;skip<4;skip++){M6 q;int z=0;for(int j=0;j<4;j++)if(j!=skip){q[z++]=2*j;q[z++]=2*j+1;}orig.push_back(q);}
    cout<<"HH HL LL total initial switched bad\n";
    for(int hh=1;hh<=4;hh++)for(int hl=0;hh+hl<=4;hl++){
        if(hh==1&&hl==0)continue; // three LL edges: previous all-low certificate
        run(hh,hl);
    }
}
