// Independent exact exclusion of a subgroup as the first merged size-20 factor.
// g++ -O3 -std=c++17 affine_p5_subgroup.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mat=array<int,4>;using Elem=array<int,3>;using Mask=uint32_t;
const Mat I{1,0,0,1};const Mask FULL=(1u<<30)-1;
Mat mm(Mat a,Mat b){return {(a[0]*b[0]+a[1]*b[2])%5,(a[0]*b[1]+a[1]*b[3])%5,(a[2]*b[0]+a[3]*b[2])%5,(a[2]*b[1]+a[3]*b[3])%5};}
Mat inv(Mat a){return {a[3],(5-a[1])%5,(5-a[2])%5,a[0]};}
vector<Mat>H;map<Mat,int>hi;int mt[24][24];
Elem mul(Elem x,Elem y){auto a=H[x[2]];return {(x[0]+a[0]*y[0]+a[1]*y[1])%5,(x[1]+a[2]*y[0]+a[3]*y[1])%5,mt[x[2]][y[2]]};}
vector<Mask>by[30];unordered_set<Mask>failed;uint64_t nodes;
bool cover(Mask occupied){
    ++nodes;if(occupied==FULL)return true;if(failed.count(occupied))return false;
    vector<Mask>best;bool first=true;
    for(Mask rem=FULL^occupied;rem;rem&=rem-1){int v=__builtin_ctz(rem);vector<Mask>opts;for(Mask t:by[v])if(!(occupied&t))opts.push_back(t);
        if(opts.empty()){failed.insert(occupied);return false;}
        if(first||opts.size()<best.size()){first=false;best=move(opts);if(best.size()==1)break;}}
    for(Mask t:best)if(cover(occupied|t))return true;
    failed.insert(occupied);return false;
}
int main(){
    Mat a{0,1,4,0},b{0,2,2,0};set<Mat>Q{I};
    for(;;){auto old=Q;for(Mat x:old){Q.insert(mm(x,a));Q.insert(mm(x,b));}if(Q==old)break;}assert(Q.size()==8);
    H.push_back(I);for(int i=0;i<5;i++)for(int j=0;j<5;j++)for(int k=0;k<5;k++)for(int l=0;l<5;l++){
        Mat h{i,j,k,l};if((i*l-j*k+25)%5!=1||h==I)continue;bool ok=true;for(Mat q:Q)if(!Q.count(mm(mm(h,q),inv(h))))ok=false;if(ok)H.push_back(h);}
    assert(H.size()==24);for(int i=0;i<24;i++)hi[H[i]]=i;for(int i=0;i<24;i++)for(int j=0;j<24;j++)mt[i][j]=hi.at(mm(H[i],H[j]));
    set<Elem>G,K;for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int h=0;h<24;h++)G.insert({x,y,h});
    int h=0;for(int i=0;i<4;i++){for(int t=0;t<5;t++)K.insert({t,2*t%5,h});h=mt[h][hi.at(a)];}assert(h==0&&K.size()==20);
    for(auto x:K)for(auto y:K)assert(K.count(mul(x,y)));
    vector<Elem>reps;map<Elem,int>idx;for(auto g:G)if(!idx.count(g)){int n=reps.size();for(auto k:K){auto x=mul(k,g);assert(!idx.count(x));idx[x]=n;}reps.push_back(g);}
    assert(reps.size()==30&&idx.size()==600);
    vector<array<int,30>>perms;for(auto g:G){array<int,30>pi;set<int>im;for(int v=0;v<30;v++){pi[v]=idx.at(mul(reps[v],g));im.insert(pi[v]);}assert(im.size()==30);perms.push_back(pi);}
    set<Mask>unseen;for(int i=0;i<30;i++)for(int j=i+1;j<30;j++)for(int k=j+1;k<30;k++)unseen.insert((1u<<i)|(1u<<j)|(1u<<k));assert(unseen.size()==4060);
    int orbits=0;uint64_t allnodes=0,allstates=0;while(!unseen.empty()){
        Mask init=*unseen.begin();set<Mask>tiles;for(auto pi:perms){Mask t=0;for(Mask rem=init;rem;rem&=rem-1)t|=1u<<pi[__builtin_ctz(rem)];tiles.insert(t);}assert(tiles.count(init));
        for(Mask t:tiles)assert(unseen.erase(t)==1);
        for(auto&v:by)v.clear();for(Mask t:tiles)for(Mask rem=t;rem;rem&=rem-1)by[__builtin_ctz(rem)].push_back(t);
        failed.clear();nodes=0;bool ok=cover(init);cout<<"orbit "<<orbits++<<" tiles "<<tiles.size()<<" nodes "<<nodes<<" failed "<<failed.size()<<" exact_cover "<<ok<<endl;
        assert(!ok);allnodes+=nodes;allstates+=failed.size();
    }
    assert(orbits==16);cout<<"PASS 4060 triples, "<<orbits<<" orbits, "<<allnodes<<" recursive calls, "<<allstates<<" failed states\n";
}
