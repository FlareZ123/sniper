// Exact three-row parity-group closure; C++20, assertions enabled.
// Usage: ./CreditClosure22 [--literal]
// Default uses translation representatives; --literal explores the larger
// unnormalized state space. No numerical arithmetic or graph-order cutoff.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <set>
#include <string_view>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Triple=array<int,3>;
constexpr Mask FULL=~Mask(0);
constexpr int CAP=5;
int add[32][32], neg[32], code[4][4][4];
Triple xyz[32];
bool literal=false;

Mask shift(Mask a,int t){
    Mask r=0;
    while(a){int i=countr_zero(a);a&=a-1;r|=Mask(1)<<add[i][t];}
    return r;
}
Mask canonical(Mask a){
    assert(a!=0);
    Mask r=FULL;
    for(Mask m=a;m;m&=m-1)r=min(r,shift(a,neg[countr_zero(m)]));
    return r;
}
Mask sum(Mask a,Mask b){
    Mask r=0;
    for(;b;b&=b-1){r|=shift(a,countr_zero(b));if(r==FULL)return FULL;}
    return literal?r:canonical(r);
}
struct State{
    Mask m;Triple c;bool rich;
    uint64_t key()const{
        uint64_t k=uint64_t(m)*2+rich;
        for(int x:c)k=k*(CAP+1)+x;
        return k;
    }
};
bool at_least(const Triple&c,int k){return min({c[0],c[1],c[2]})>=k;}

// p_i is the prescribed LOW of the total incidence count at a leaf.
// Its single distinguished crossing bit is x_i=p_i XOR low(r_i).
// H_i is the HIGH of r_i+x_i. Constant residue offsets only translate
// the requested high differences. The pair image is (r_0-x_1,r_2).
void check_leaf_images(Mask m,bool strong){
    for(int s0=0;s0<4;s0++)for(int s1=0;s1<4;s1++)for(int s2=0;s2<4;s2++)
    for(int p=0;p<8;p++){
        unsigned rel=0;uint16_t im[2]={0,0};
        for(Mask a=m;a;a&=a-1){
            auto v=xyz[countr_zero(a)];
            int r[3]={(v[0]+s0)%4,(v[1]+s1)%4,(v[2]+s2)%4},x[3],h[3];
            for(int j=0;j<3;j++){x[j]=((p>>j)&1)^(r[j]&1);h[j]=((r[j]+x[j])/2)&1;}
            rel|=1u<<((h[0]^h[1])+2*(h[0]^h[2]));
            int z=(r[0]-x[1]+4)%4;
            im[h[0]^h[1]]|=uint16_t(1u<<(z+4*r[2]));
        }
        assert(rel==15);  // all two-relative-high requests on the three leaves
        for(int t=0;t<2;t++)assert(popcount(im[t])>=(strong?4:1));
    }
}

int main(int argc,char**argv){
    assert(argc<=2);
    if(argc==2){assert(string_view(argv[1])=="--literal");literal=true;}
    // E={x+y+z even} ~= Z4 x Z4 x Z2, encoded as a+4b+16c.
    for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<2;c++){
        int i=a+4*b+16*c;xyz[i]={a,b,(a+b+2*c)%4};code[a][b][xyz[i][2]]=i;
    }
    for(int i=0;i<32;i++)for(int j=0;j<32;j++){
        auto a=xyz[i],b=xyz[j];
        Triple c={(a[0]+b[0])%4,(a[1]+b[1])%4,(a[2]+b[2])%4};
        int k=code[c[0]][c[1]][c[2]];
        assert(xyz[k]==c);
        assert(k==((i+j)%4)+4*((i/4+j/4)%4)+16*((i/16+j/16)%2));
        add[i][j]=k;if(k==0)neg[i]=j;
    }
    vector<State> generators;
    unordered_set<uint64_t> gen_keys;
    for(int a=0;a<=CAP;a++)for(int b=0;b<=CAP;b++)for(int c=0;c<=CAP;c++){
        int mass=a+b+c;if(mass<2)continue;
        int rows=(a>0)+(b>0)+(c>0);
        Triple credit={min(a,b+c),min(b,a+c),min(c,a+b)};
        for(int p=0;p<2;p++){
            Mask m=0;
            for(int x=0;x<=min(a,3);x++)for(int y=0;y<=min(b,3);y++)for(int z=0;z<=min(c,3);z++)
                if((x+y+z)%2==p)m|=Mask(1)<<code[x][y][(z+p)%4];
            assert(m!=0);
            State g={literal?m:canonical(m),credit,mass>=3||(rows==1&&p==0)};
            if(gen_keys.insert(g.key()).second)generators.push_back(g);
        }
    }
    vector<State> queue={{1,{0,0,0},false}};
    unordered_set<uint64_t> visited={queue[0].key()};
    set<Mask> shapes2={FULL},shapes3={FULL};
    for(size_t i=0;i<queue.size();i++){
        State s=queue[i]; // copy: vector grows below
        if(s.rich){
            assert(!at_least(s.c,5));
            if(at_least(s.c,2))shapes2.insert(canonical(s.m));
            if(at_least(s.c,3))shapes3.insert(canonical(s.m));
        }
        for(const auto&g:generators){
            Mask m=sum(s.m,g.m);if(m==FULL)continue;
            Triple c;for(int j=0;j<3;j++)c[j]=min(CAP,s.c[j]+g.c[j]);
            State t={m,c,s.rich||g.rich};
            if(visited.insert(t.key()).second)queue.push_back(t);
        }
    }
    // The full parity coset is absorbing; its leaf responses are checked too.
    for(Mask m:shapes2)check_leaf_images(m,shapes3.count(m)>0);
    assert(generators.size()==(literal?196:155));
    assert(queue.size()==(literal?183658:7122));
    printf("PASS %s generators=%zu states=%zu leaf-shapes-2=%zu leaf-shapes-3=%zu\n",
        literal?"literal":"normalized",generators.size(),queue.size(),shapes2.size(),shapes3.size());
}
