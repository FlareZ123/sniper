// Exact enumeration of vertex-minimal cone families with empty intersection.
// A switch making vertex 0 a source preserves every cone four-set.
// Compile: g++ -O3 -std=c++17 cone_cover_agent20.cpp -o cone_cover20
// Run: ./cone_cover20 (enumerates all normalized tournaments on 4..8 vertices).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int N,M,a[8][8];
bool cyc(int i,int j,int k){return a[i][j]==a[j][k] && a[i][j]!=a[i][k];}
bool cone(const array<int,4>& q){
    for(int i=0;i<4;i++){
        int b[3],t=0; for(int j=0;j<4;j++) if(j!=i) b[t++]=q[j];
        int x=q[i];
        if(a[x][b[0]]==a[x][b[1]] && a[x][b[0]]==a[x][b[2]] && cyc(b[0],b[1],b[2])) return true;
    }
    return false;
}
int main(){
    const uint64_t expected_all[9]={0,0,0,0,0,0,160,18608,1851152};
    const uint64_t expected_min[9]={0,0,0,0,0,0,160,1008,3360};
    for(N=4;N<=8;N++){
        M=1<<N;
        vector<array<int,4>> qs; vector<int> masks;
        for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)for(int l=k+1;l<N;l++){
            qs.push_back({i,j,k,l}); masks.push_back((1<<i)|(1<<j)|(1<<k)|(1<<l));
        }
        for(int i=1;i<N;i++)a[0][i]=1,a[i][0]=-1;
        int E=(N-1)*(N-2)/2; uint64_t cnt=0,minct=0;
        map<array<int,9>,uint64_t> hist;
        for(uint32_t s=0;s<(1u<<E);s++){
            int t=0; for(int i=1;i<N;i++)for(int j=i+1;j<N;j++){
                a[i][j]=(s>>t++&1)?1:-1; a[j][i]=-a[i][j];
            }
            vector<int>C; int I=M-1;
            for(size_t i=0;i<qs.size();i++)if(cone(qs[i]))C.push_back(masks[i]),I&=masks[i];
            // Empty cone family has intersection equal to the full universe.
            if(I)continue; cnt++;
            bool minimal=true;
            for(int x=0;x<N;x++){
                int J=M-1; for(int q:C)if(!(q>>x&1))J&=q;
                if(!J){minimal=false;break;}
            }
            if(!minimal)continue; minct++;
            array<int,9> v{}; bool hit[256]={}; vector<int> triples;
            for(int d=1;d<M;d++){
                bool ok=true; for(int q:C)if(!(q&d)){ok=false;break;}
                if(!ok)continue; hit[d]=1;
                bool min=true; for(int x=0;x<N;x++)if((d>>x&1)&&hit[d^(1<<x)]){min=false;break;}
                if(min){int k=__builtin_popcount((unsigned)d); v[k]++; if(k==3)triples.push_back(d);}
            }
            assert(v[0]==0&&v[1]==0&&v[2]<=9&&v[3]<=2);
            for(int k=4;k<=8;k++)assert(v[k]==0);
            if(v[3]){
                assert(N==6&&v[2]==9&&v[3]==2);
                assert(triples.size()==2&&(triples[0]&triples[1])==0&&(triples[0]|triples[1])==M-1);
                for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
                    int d=(1<<i)|(1<<j);
                    assert(hit[d]==bool((d&triples[0])&&(d&triples[1])));
                }
            }
            hist[v]++;
        }
        assert(cnt==expected_all[N] && minct==expected_min[N]);
        cout<<"N="<<N<<" normalized="<<(1u<<E)<<" empty-intersection="<<cnt<<" minimal="<<minct<<"\n";
        for(auto [v,k]:hist){
            cout<<"  count="<<k<<" minimal transversals:";
            for(int i=0;i<=N;i++)if(v[i])cout<<" "<<i<<":"<<v[i];
            cout<<"\n";
        }
    }
}
