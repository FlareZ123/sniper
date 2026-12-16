// Exact finite certificate for 94 p(F) + 5 T(F) <= 2184 on seven vertices.
// Compile: g++ -O3 -std=c++17 archdeacon7.cpp -o archdeacon7 && ./archdeacon7
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Order=vector<int>;
using Orders=vector<Order>;
static int pop(int x) { return __builtin_popcount((unsigned)x); }
static int first(int x) { assert(x); return __builtin_ctz((unsigned)x); }
static vector<int> quartets(int n) {
    vector<int> q;
    for(int a=0;a<n;a++) for(int b=a+1;b<n;b++)
    for(int c=b+1;c<n;c++) for(int d=c+1;d<n;d++)
        q.push_back((1<<a)|(1<<b)|(1<<c)|(1<<d));
    return q;
}
static Orders cyclic(int n,int v) {
    Order p; for(int a=0;a<n;a++) if(a!=v) p.push_back(a);
    Orders out; do { out.push_back(p); } while(next_permutation(p.begin()+1,p.end()));
    return out;
}
// Bit k is the parity of the local three-neighbor order, xor k mod 2.
static int orientation(const Order&p,int q,int v) {
    if(!(q&(1<<v))) return 0;
    int pos[7],j[3],k=0,l=0;
    for(int i=0;i<(int)p.size();i++) pos[p[i]]=i;
    for(int a=0;a<7;a++) if(q&(1<<a)) {
        k+=a<v; if(a!=v) j[l++]=pos[a];
    }
    assert(l==3);
    return (((j[0]>j[1])^(j[0]>j[2])^(j[1]>j[2]))^(k&1))<<k;
}
static bool planar(int m) { return m==0 || m==15; }
// Sign at the distinguished extra vertex, in order (three roots, extra),
// times the indicator that the total parity of the four signs is even.
static int flag(int m,int k) {
    return pop(m)%2 ? 0 : 1-2*(((m>>k)&1)^((3-k)&1));
}
static int d5(const array<int,5>&m,const vector<int>&q) {
    int p=0,t=0;
    for(int i=0;i<5;i++) {
        p+=planar(m[i]);
        for(int j=i+1;j<5;j++) {
            int x=first(q[i]&~q[j]),y=first(q[j]&~q[i]);
            int k=pop(q[i]&((1<<x)-1)),l=pop(q[j]&((1<<y)-1));
            t+=2*flag(m[i],k)*flag(m[j],l);
        }
    }
    return 20-6*p-t;
}
static vector<array<int,5>> fiveSubs(const vector<int>&q,int n) {
    vector<array<int,5>> result;
    for(int s=0;s<(1<<n);s++) if(pop(s)==5) {
        array<int,5> a{}; int k=0;
        for(int i=0;i<(int)q.size();i++) if((q[i]&s)==q[i]) a[k++]=i;
        assert(k==5); result.push_back(a);
    }
    return result;
}
static int key5(const int*m,const array<int,5>&a) {
    int key=0; for(int i=0;i<5;i++) key|=m[a[i]]<<(4*i); return key;
}
static array<int,6> digits6(int id,int base) {
    array<int,6> a{}; for(int v=5;v>=0;v--) {a[v]=id%base; id/=base;} assert(!id); return a;
}
int main() {
    auto Q5=quartets(5),Q6=quartets(6),Q7=quartets(7);
    vector<Orders>P5,P6; for(int v=0;v<5;v++)P5.push_back(cyclic(5,v));
    for(int v=0;v<6;v++)P6.push_back(cyclic(6,v));
    auto P7=cyclic(7,6);
    // All labelled 5-systems, with each cyclic order anchored at its least label.
    static int8_t tab[1<<20]; fill(tab,tab+(1<<20),-1);
    int b5[5][6][5];
    for(int v=0;v<5;v++)for(int j=0;j<6;j++)for(int i=0;i<5;i++)
        b5[v][j][i]=orientation(P5[v][j],Q5[i],v);
    for(int id=0;id<7776;id++) {
        int a=id,key=0; array<int,5> m{};
        for(int v=4;v>=0;v--) {int j=a%6; a/=6;for(int i=0;i<5;i++)m[i]|=b5[v][j][i];}
        for(int i=0;i<5;i++)key|=m[i]<<(4*i);
        int d=d5(m,Q5); assert(d>=0 && d<=40 && d%2==0 && tab[key]==-1); tab[key]=d;
    }
    // Normalize the order at vertex 0 to (1,2,3,4,5), leaving 24^5 cases.
    auto sub6=fiveSubs(Q6,6),sub7=fiveSubs(Q7,7);
    assert(sub6.size()==6 && sub7.size()==21);
    int b6[6][24][15];
    for(int v=0;v<6;v++)for(int j=0;j<24;j++)for(int i=0;i<15;i++)
        b6[v][j][i]=orientation(P6[v][j],Q6[i],v);
    vector<int> tight; array<long long,16> hist{};
    for(int id=0;id<7962624;id++) {
        auto a=digits6(id,24); assert(a[0]==0); int m[15]={},p=0,d=0;
        for(int i=0;i<15;i++) {for(int v=0;v<6;v++)m[i]|=b6[v][a[v]][i];p+=planar(m[i]);}
        assert(p<=12);
        for(auto s:sub6) {int z=tab[key5(m,s)];assert(z>=0);d+=z;}
        if(d==0) {tight.push_back(id);hist[p]++;}
    }
    assert(tight.size()==26 && hist[0]==5 && hist[9]==10 && hist[10]==6 && hist[12]==5);
    cout<<"five: 7776 nonnegative even deficits; six: 7962624 normalized, p<=12; tight: 26 (5,10,6,5 by p=0,9,10,12)\n";
    // If D(F)=sum of seven 6-deficits <=8, at least one 6-deletion
    // is tight: the deficits are nonnegative even integers and 7*2>8.
    // Relabel that deletion as 0..5 with p_0 normalized. Inserting vertex
    // 6 in each cyclic order gives 5^6 possibilities; its order has 120.
    int ext[20],k=0;for(int i=0;i<35;i++)if(Q7[i]&(1<<6))ext[k++]=i;assert(k==20);
    int bt[120][20];for(int j=0;j<120;j++)for(int i=0;i<20;i++)bt[j][i]=orientation(P7[j],Q7[ext[i]],6);
    long long tested=0,passedp=0,small=0;
    for(int id:tight) {
        auto c=digits6(id,24); int b[6][5][20],mask[35]={},pbase=0;
        for(int i=0;i<35;i++)if(!(Q7[i]&(1<<6))) {
            for(int v=0;v<6;v++)mask[i]|=orientation(P6[v][c[v]],Q7[i],v);
            pbase+=planar(mask[i]);
        }
        if(pbase+20<22)continue; // At most 20 new quartets.
        for(int v=0;v<6;v++)for(int j=0;j<5;j++) {
            auto p=P6[v][c[v]];p.insert(p.begin()+j+1,6);
            for(int i=0;i<20;i++)b[v][j][i]=orientation(p,Q7[ext[i]],v);
        }
        for(int j=0;j<15625;j++) {
            auto a=digits6(j,5);int m[20],possible=0;
            for(int i=0;i<20;i++) {
                m[i]=0;for(int v=0;v<6;v++)m[i]|=b[v][a[v]][i];
                // The three old bits must agree for any new planar quartet.
                possible+=m[i]==0||m[i]==7;
            }
            if(pbase+possible<22)continue;
            for(int s=0;s<120;s++) {
                tested++;int p=pbase;
                for(int i=0;i<20;i++) {mask[ext[i]]=m[i]|bt[s][i];p+=planar(mask[ext[i]]);}
                if(p<22)continue;
                passedp++;
                int D=0;
                for(auto a:sub7) {int z=tab[key5(mask,a)];assert(z>=0);D+=2*z;if(D>8)break;}
                if(D>8)continue;
                assert(D==8 && p==26);small++;
            }
        }
    }
    cout<<"seven: unpruned="<<tested<<", p>=22="<<passedp<<", D<=8 and p>=22="<<small<<"; all have (p,D)=(26,8)\n";
    // The local inequality follows: p<=28 by deletion and p6<=12;
    // for p<=21 use D>=0; for 22<=p<=26 use D>=8;
    // for 27<=p<=28 use D>=12 (D is a multiple of 4).
    for(int p=0;p<=28;p++) {int D=p<=21?0:p<=26?8:12;assert(5*D>=8*(p-21));}
}
