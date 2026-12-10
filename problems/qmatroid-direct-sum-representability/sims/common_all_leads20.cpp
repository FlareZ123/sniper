// Count all 31 outer leading phases in the common-core determinant-zero branch.
#define main special_common_unused_main
#include "special_common_orbit20.cpp"
#undef main
int main(){init();int xs[2]={D[0],D[1]};int direction[Q+1]={};Pt sdir[Q+1];for(int x:P){Pt s=S(x);direction[dir(s)]=1;sdir[dir(s)]=s;}
 long long counts[31][2]={},cores[2][2]={},phasebad[31][2]={},nonsplit[31][2]={},rootcount[31][2]={};
 for(int c=1;c<Q;c++)for(int a=0;a<Q;a++){
  bool seen[Q]={},good=true;for(int y:P){Pt t=T(y,a,c);int k=dir(t);if(!direction[k])continue;Pt s=sdir[k];int lam=pn[t.v?mu[s.v][iv[t.v]]:mu[s.u][iv[t.u]]];if(seen[lam]){good=false;break;}seen[lam]=true;}
  int b=ad[1][ne[a]],cc=ad[a][ne[c]],d=ad[ad[1][c]][ne[a]];int rank=(b==0&&cc==0)?6:(b&&cc&&norm[cc]==norm[ne[b]]?8:9);if(!good||(!a&&!d))continue;assert(rank>=8);cores[rank-8][c<5]++;int na=ad[1][ne[a]];auto n=normalST(a,c);
  for(int mi=0;mi<31;mi++){int m=P[mi],im=iv[m];vector<int> roots;for(int e:D)if(!tr[mu[m][iv[mu[e][c]]]])roots.push_back(e);assert(roots.size()<=2);nonsplit[mi][rank-8]+=roots.empty();rootcount[mi][rank-8]+=roots.size();
   for(int idx=0;idx<(int)roots.size();idx++){int eL=roots[idx],eR=roots[roots.size()-1-idx];int L=tr[mu[eL][fb[mu[m][iv[mu[eL][c]]]]]],Rval=tr[mu[eR][fb[mu[m][iv[mu[eR][c]]]]]];int Rp=mu[c][(10-2*L)%5],R=(20-2*(Rval+tr[mu[m][mu[na][iv[c]]]]))%5;
    int sum=-1;for(int s=0;s<Q;s+=5){bool ok=true;int Z=ad[s][mu[im][mu[R][Rp]]];for(int e:D){array<int,9> A{};for(int i=0;i<2;i++)for(int j=0;j<2;j++)A[i*3+j]=tr[mu[e][mu[im][mu[xs[i]][mu[c][xs[j]]]]]];for(int i=0;i<2;i++){A[i*3+2]=tr[mu[e][ad[fb[xs[i]]][mu[mu[Rp][im]][xs[i]]]]];A[6+i]=tr[mu[e][ad[ad[fb[xs[i]]][mu[na][xs[i]]]][mu[mu[R][im]][mu[c][xs[i]]]]]];}A[8]=tr[mu[e][Z]];if(det3(A)){ok=false;break;}}if(ok){assert(sum<0);sum=s;}}
    assert(sum>=0);int num=0;for(int sa=0;sa<Q;sa+=5){int sb=ad[sum][ne[sa]];assert(sb%5==0);if(!evaln(n,ad[sb][ne[sa]],ad[Rp][ne[R]]))continue;num++;}assert(c<5?(num==0||num==25):num==20);counts[mi][rank-8]+=num;if(!num)phasebad[mi][rank-8]++;
   }
  }
 }
 long long tot[2]={},bad[2]={};cout<<"cores by rank and c outside/inside F: "<<cores[0][0]<<" "<<cores[0][1]<<" "<<cores[1][0]<<" "<<cores[1][1]<<endl;cout<<"lead rank8 rank9 phasebad8 phasebad9 roots8 roots9\n";for(int i=0;i<31;i++){cout<<P[i]<<" "<<counts[i][0]<<" "<<counts[i][1]<<" "<<phasebad[i][0]<<" "<<phasebad[i][1]<<" "<<rootcount[i][0]<<" "<<rootcount[i][1]<<"\n";for(int r=0;r<2;r++){tot[r]+=counts[i][r];bad[r]+=phasebad[i][r];}}
 assert(counts[0][0]==57600&&counts[0][1]==273600);cout<<"TOTAL rank8="<<tot[0]<<" rank9="<<tot[1]<<" all="<<tot[0]+tot[1]<<" phasebad8="<<bad[0]<<" phasebad9="<<bad[1]<<endl;
}
