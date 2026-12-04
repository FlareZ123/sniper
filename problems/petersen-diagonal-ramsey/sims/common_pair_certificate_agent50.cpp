#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask6 = array<int,6>;
vector<Mask6> matches;
int pc[256];
vector<int> low;
uint64_t total, switched, bad, homogeneous_bad, distinct_hh_bad;
int HH, HL;

void matching(Mask6 &p,int pos,int left) {
    if(!left){matches.push_back(p);return;}
    int a=__builtin_ctz((unsigned)left); left^=1<<a;
    for(int b=a+1;b<6;b++) if(left>>b&1){
        p[pos]=a;p[pos+1]=b;matching(p,pos+2,left^(1<<b));
    }
}
bool hall(const array<int,4>& s){
    for(int i=1;i<16;i++){
        int u=0;for(int j=0;j<4;j++) if(i>>j&1) u|=s[j];
        if(pc[u]<__builtin_popcount((unsigned)i)) return false;
    }
    return true;
}
bool embed(const Mask6& x, const Mask6& p){
    // Opposite edge pairs of K4: (01,23),(02,13),(03,12).
    // Try two literal orientations; success is sufficient.
    int a=x[p[0]],b=x[p[1]],c=x[p[2]],d=x[p[3]],e=x[p[4]],f=x[p[5]];
    return hall({255^(a|c|e),255^(a|d|f),255^(b|c|f),255^(b|d|e)}) ||
           hall({255^(b|c|e),255^(b|d|f),255^(a|c|f),255^(a|d|e)});
}
bool blue(const Mask6& x,int i,int j){
    // Original matching edge, or forced by red P with two adjacent outsiders.
    return (i^1)==j || (pc[x[i]]>=2 && pc[x[j]]>=2 && pc[x[i]|x[j]]>=4);
}
void check(const Mask6& x){
    ++total;
    if(embed(x,matches[0])) return;
    for(size_t i=1;i<matches.size();i++){
        const auto& p=matches[i];
        if(blue(x,p[0],p[1])&&blue(x,p[2],p[3])&&blue(x,p[4],p[5])&&embed(x,p)){
            ++switched;return;
        }
    }
    ++bad;
    int first=-1;bool homogeneous=true,distinct_hh=false;
    for(int t:x) if(pc[t]==3){if(first<0) first=t; else if(t!=first) homogeneous=false;}
    for(int i=0;i<HH;i++) if(x[2*i]!=x[2*i+1]) distinct_hh=true;
    if(homogeneous){++homogeneous_bad;assert(HH==1 && HL==0);}
    if(distinct_hh) ++distinct_hh_bad;
    assert(!distinct_hh);
}
int main(){
    for(int i=0;i<256;i++){pc[i]=__builtin_popcount((unsigned)i);if(pc[i]<=2)low.push_back(i);}
    assert(low.size()==37);
    Mask6 p;matching(p,0,63);assert(matches.size()==15 && (matches[0]==Mask6{0,1,2,3,4,5}));
    vector<pair<int,int>> pairs;
    for(size_t i=0;i<low.size();i++)for(size_t j=i;j<low.size();j++)pairs.emplace_back(low[i],low[j]);
    assert(pairs.size()==703);
    cout<<"HH HL LL total switched bad homogeneous_bad distinct_HH_bad\n";
    for(HH=0;HH<=3;HH++)for(HL=0;HH+HL<=3;HL++){
        int LL=3-HH-HL;total=switched=bad=homogeneous_bad=distinct_hh_bad=0;
        Mask6 x{};vector<int> hi,lo;
        for(int i=0;i<2*HH;i++)hi.push_back(i);
        for(int h=0;h<HL;h++){hi.push_back(2*HH+2*h);lo.push_back(2*HH+2*h+1);}
        auto rl=[&](auto&& self,int h,int l,int first)->void{
            if(h<(int)lo.size()){for(int j:low){x[lo[h]]=j;self(self,h+1,l,0);}return;}
            if(l<LL){for(int j=first;j<(int)pairs.size();j++){
                x[2*(HH+HL+l)]=pairs[j].first;x[2*(HH+HL+l)+1]=pairs[j].second;
                self(self,h,l+1,j);
            }return;}
            check(x);
        };
        // All high triples contain {0,1}. Their remaining coordinates
        // are enumerated by restricted-growth strings modulo permutations of 2..7.
        auto rh=[&](auto&& self,int h,int m)->void{
            if(h==(int)hi.size()){rl(rl,0,0,0);return;}
            for(int j=0;j<=m&&j<6;j++){x[hi[h]]=3|(4<<j);self(self,h+1,max(m,j+1));}
        };
        rh(rh,0,0);
        cout<<HH<<' '<<HL<<' '<<LL<<' '<<total<<' '<<switched<<' '<<bad<<' '
            <<homogeneous_bad<<' '<<distinct_hh_bad<<endl;
    }
}
