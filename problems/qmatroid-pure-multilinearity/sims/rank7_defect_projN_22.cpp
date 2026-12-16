#define HIGH_NO_MAIN
#include "rank7_defect_proj3_22.cpp"

// A and B have rank 3 and fixed dimension 2. In a triple A+Y+T=I,
// with all three ranks 3, write D_A=A^2+A=u_A h_A and D_Y=Y^2+Y=u_Y h_Y.
// A Y=u_A h_Y and Y A=u_Y h_A follow from the rank-nine factorization.
// If T is a projection, either u_A=u_Y or h_A=h_Y, and the two types differ.
// This limits relative scalar conjugation to at most two explicit candidates.
int nonfixedImage(const High& A){for(int j=0;j<8;j++){int w=(A.B>>(8*j))&255;if(app(A.B,w)!=w)return w;}assert(false);return 0;}
bool crossStruct(const High&A,const High&B,int c,int wa,int wb){
 if(!b23[B.fi][A.ri].has(mul[c][B.fs]))return false;
 if(!b23[A.fi][B.ri].has(mul[A.fs][inv[c]]))return false;
 return app(A.B,mul[c][wb])==A.u && mul[c][app(B.B,mul[inv[c]][wa])]==mul[c][B.u];
}
struct CN{u64 lines=0,scalar=0,pairs=0,rel=0,structok=0,rankok=0,local=0,cross=0,leaves=0;};
void orientN(int a,int p,int q,CN&n,FILE*out){int z=p^q;auto &P=row[p],&Q=row[q],&L=row[z];assert(P.S.size()==16&&Q.S.size()==16&&L.S.size()!=16);
 int ratios[3][4],kk=0;for(int e=0;e<2;e++)for(int h=0;h<2;h++){ratios[0][kk]=mul[p^e][inv[q^h]];ratios[1][kk]=mul[p^e][inv[z^h]];ratios[2][kk]=mul[q^e][inv[z^h]];kk++;}
 for(int fi=1;fi<(int)P.reps.size();fi++){int f=P.reps[fi];auto pa=loc3[p][fi];
 for(int g=0;g<256;g++)if(emod[g]==g){int gj=Q.cls[g];if(!gj)continue;auto qb=loc3[q][gj];int c[4];bool ok=true;for(int j=0;j<4;j++){int r=ratios[0][j];c[j]=f^mul[r][g];if(!row[r].cls[c[j]]){ok=false;break;}}if(!ok)continue;n.scalar++;
 for(int d=1;d<256;d++){auto &ps=pa.rec->high[mul[d][inv[pa.s]]],&qs=qb.rec->high[mul[d][inv[qb.s]]];if(ps.empty()||qs.empty())continue;int h=f^g^d;if(!L.cls[h])continue;bool pass=true;for(int i=1;i<=2&&pass;i++)for(int r:ratios[i])if(!row[r].cls[(i==1?f:g)^mul[r][h]]){pass=false;break;}if(!pass)continue;
 for(auto &A:ps)if(A.typ){int wa=nonfixedImage(A);for(auto &B:qs)if(B.typ&&B.typ!=A.typ){n.pairs++;int cs[2]={mul[A.u][inv[B.u]],mul[B.h][inv[A.h]]};for(int k=0;k<2;k++){int t=cs[k];if(k&&t==cs[0])continue;n.rel++;if(!b23[B.fi][A.ri].has(mul[t][B.fs])||!b23[A.fi][B.ri].has(mul[A.fs][inv[t]]))continue;int wb=nonfixedImage(B);if(!crossStruct(A,B,t,wa,wb))continue;n.structok++;Mat Y=conjugate(B.B,t),T=scal[1]^A.B^Y;assert(square(T)==T);if(matrank(T)!=3)continue;n.rankok++;if(!localOK(z,h,d,T))continue;n.local++;for(int j=0;j<4;j++)if(!crossOK(ratios[0][j],c[j],d,A.B,Y)){pass=false;break;}if(!pass){pass=true;continue;}n.cross++;n.leaves++;fprintf(out,"%d %d %d %d %d %d %llu %llu\n",a,p,q,f,g,d,(unsigned long long)A.B,(unsigned long long)Y);}
 }}
 }
 }
 }
}
void scanN(int a,int lo,int hi,const char*path){prepare3(a);CN n;FILE*out=fopen(path,"w");assert(out);int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<lo||tid>=hi)continue;int v[]={p,q,p^q};vector<int>g;for(int x:v)if(row[x].S.size()==16)g.push_back(x);if(g.size()!=2)continue;n.lines++;orientN(a,g[0],g[1],n,out);}assert(tid==2666);fclose(out);printf("PROJN %d %d %d lines %llu scalar %llu pairs %llu relatives %llu struct %llu rank %llu local %llu cross %llu leaves %llu\n",a,lo,hi,(unsigned long long)n.lines,(unsigned long long)n.scalar,(unsigned long long)n.pairs,(unsigned long long)n.rel,(unsigned long long)n.structok,(unsigned long long)n.rankok,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
#ifndef N_NO_MAIN
int main(int argc,char**argv){init();for(int h=0;h<256;h++){int v=0;for(int j=0;j<8;j++)if(tr[h][1<<j])v|=1<<j;fromTrace[v]=h;}for(int x=0;x<256;x++)for(int j=0;j<8;j++)scal[x]|=Mat(mul[x][1<<j])<<(8*j);gen_cosets();for(auto&[C,_]:records)HR[C];prepOrbits();for(rowId=0;rowId<381;rowId++){prep(orbit3[rowId]);for(auto&[C,rec]:HR)analyzeHigh(C,rec);}u64 np=0,nh=0;for(auto&[C,rec]:HR){np+=rec.projs.size();for(auto&v:rec.high)nh+=v.size();}assert(np==235026&&nh==6989644);fprintf(stderr,"local high maps %llu projections %llu\n",(unsigned long long)nh,(unsigned long long)np);masks();if(argc==5)scanN(tops[atoi(argv[1])],atoi(argv[2]),atoi(argv[3]),argv[4]);else if(argc==3){for(int i=atoi(argv[1]);i<atoi(argv[2]);i++){char path[100];snprintf(path,sizeof(path),"projN-%d.wit",i);scanN(tops[i],0,2667,path);}}else return 2;}

#endif
